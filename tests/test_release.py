"""Real local Git history with a GitHub API double. No network or signing key."""
from contextlib import chdir, redirect_stdout
import hashlib
from io import StringIO
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'tools'))
import release as rel

VERSION = "0.99.0"
TAG = "v" + VERSION
FILE = rel.NAME + "-" + VERSION
APK = FILE + ".apk"
PAYLOAD = b"example for release test"
def GIT(*args):
    return COMMAND("git", *args).decode().strip()

COMMAND = rel.command


class FakeHub:
    def __init__(self):
        self.binary = None
        self.fail_upload = False
        self.damaged = False
        self.draft = True
        self.calls = []
        self.cert = rel.CERT
        self.code = 28
        self.pending = 1
        self.processing = 1

    def __call__(self, tool, *args, **kw):
        if tool == "apksigner":
            assert args[:3] == ("verify", "--verbose", "--print-certs")
            assert Path(args[3]).read_bytes() == PAYLOAD
            return f"Number of signers: 1\nSigner #1 certificate SHA-256 digest: {self.cert}".encode()
        if Path(tool).name in ("aapt2", "aapt"):
            return (f"package: name='com.secrets_of_meditation.app.restore' "
                    f"versionCode='{self.code}' versionName='{VERSION}'").encode()
        if tool == "git":
            if args[0] == "ls-remote":
                return COMMAND("git","ls-remote","--refs","origin",*args[3:])
            if args[0] == "remote":
                assert GIT(*args).endswith("/bare.git")
                return f"git@github.com:{rel.REPO}.git".encode()
            if args[0] == "push":
                assert args[1:] == ("--no-follow-tags","origin",GIT("rev-parse","HEAD")+":refs/tags/"+TAG)
                assert GIT("remote","get-url","--push","origin").endswith("/bare.git")
            return COMMAND(tool, *args, **kw)
        assert tool == "gh"
        self.calls.append(args)
        if args[:2] == ("auth", "status"):
            return b""
        if args == ("api", rel.API + "?per_page=100"):
            if self.pending:
                self.pending -= 1
                return b"[]"
            assets = []
            if self.binary is not None:
                assets = [dict(id=41, name=APK, size=len(self.binary),
                               state="starter" if self.processing else "uploaded")]
                self.processing = 0
            return json.dumps([dict(id=1, tag_name=TAG, assets=assets, draft=self.draft)]).encode()
        if args[:3] == ("release","upload",TAG):
            assert self.binary is None and self.draft and "--clobber" not in args
            if self.fail_upload:
                raise RuntimeError("Upload interrupted")
            self.binary = Path(args[3]).read_bytes()
            return b""
        if args == ("api", "-H", "Accept: application/octet-stream", rel.API+"/assets/41"):
            return b"x"*len(self.binary) if self.damaged else self.binary
        if args[:4] == ("api", "-X", "PATCH", rel.API + "/1"):
            assert self.binary == PAYLOAD and "draft=false" in args and "prerelease=true" in args
            assert not self.damaged
            self.draft = False
            return b"{}"
        raise AssertionError(args)


class ReleaseTest(unittest.TestCase):
    def setUp(self):
        base = Path(self.enterContext(tempfile.TemporaryDirectory()))
        self.enterContext(chdir(base))
        GIT("init", "--bare", "-b", "main", "bare.git")
        GIT("init", "-b", "main", "upstream")
        with chdir("upstream"):
            GIT("config","user.name","Test")
            GIT("config","user.email","test@example.org")
            GIT("commit","--allow-empty","-m","base")
            Path("app").mkdir()
            Path("app/build.gradle").write_text(f"versionName '{VERSION}'\nversionCode 28\n")
            GIT("add","app")
            GIT("commit","-m","candidate")
            GIT("push",str(base/"bare.git"),"main")
        GIT("clone",str(base/"bare.git"),"work")
        self.enterContext(chdir("work"))
        Path("releases").mkdir()
        self.apk = Path("releases") / APK
        self.apk.write_bytes(PAYLOAD)
        self.hub = FakeHub()
        self.enterContext(patch.object(rel, "command", self.hub))
        self.enterContext(patch.object(rel, "POLL", 0))
        self.log=self.enterContext(redirect_stdout(StringIO()))

    def test_release_and_repeat(self):
        rel.run(VERSION,False)
        self.assertIn("Waiting for the draft",self.log.getvalue())
        self.assertIn("Waiting for GitHub to finish",self.log.getvalue())
        self.assertIn("Done",self.log.getvalue())
        self.assertEqual(self.hub.binary,PAYLOAD)
        self.assertFalse(self.hub.draft)
        remote = GIT("ls-remote", "origin", "refs/heads/main", "refs/tags/"+TAG).splitlines()
        self.assertEqual([x.split()[0] for x in remote],[GIT("rev-parse","HEAD")]*2)
        rel.run(VERSION,False)
        self.assertIn("Already published",self.log.getvalue())
        self.assertEqual(sum(a[:2]==("release","upload") for a in self.hub.calls),1)

    def test_failed_upload_and_interrupted_verification(self):
        self.hub.fail_upload = True
        with self.assertRaisesRegex(RuntimeError, "interrupted"):
            rel.run(VERSION,False)
        self.assertTrue(self.hub.draft)
        self.hub.fail_upload = False
        self.hub.damaged = True
        with self.assertRaisesRegex(RuntimeError, "SHA-256 differs"):
            rel.run(VERSION,False)
        self.assertTrue(self.hub.draft)
        self.hub.damaged = False
        rel.run(VERSION,False)
        self.assertFalse(self.hub.draft)

    def test_dry_run_and_wrong_file(self):
        before = GIT("rev-parse","HEAD")
        rel.run(VERSION,True)
        Path("checksums").mkdir()
        checksum = Path("checksums") / (APK+".sha256")
        checksum.write_text(hashlib.sha256(PAYLOAD).hexdigest()+"  "+APK+"\n")
        rel.run(VERSION,True)
        self.apk.write_bytes(b"other")
        with self.assertRaisesRegex(RuntimeError,"checksum mismatch"):
            rel.run(VERSION,False)
        self.assertEqual(before,GIT("rev-parse","HEAD"))
        self.assertFalse(GIT("tag","--list"))
        self.assertFalse(self.hub.calls)

    def test_missing_signed_apk(self):
        self.apk.rename(Path("releases") / (FILE+"-unsigned.apk"))
        with self.assertRaisesRegex(RuntimeError, "sign.sh"):
            rel.run(VERSION,False)
        self.assertFalse(self.hub.calls)

    def test_wrong_signer_or_build(self):
        self.hub.cert = "other"
        with self.assertRaisesRegex(RuntimeError, "certificate"):
            rel.run(VERSION,False)
        self.hub.cert = rel.CERT
        self.hub.code += 1
        with self.assertRaisesRegex(RuntimeError, "build number"):
            rel.run(VERSION,False)
        self.assertFalse(self.hub.calls)

    def test_wrong_version_and_dirty_main(self):
        (self.apk.parent / (rel.NAME+"-0.98.0.apk")).write_bytes(PAYLOAD)
        with self.assertRaisesRegex(RuntimeError, "Requested version"):
            rel.run("0.98.0",False)
        Path("app/build.gradle").write_text("edited")
        with self.assertRaisesRegex(RuntimeError, "local edits"):
            rel.run(VERSION,False)
        self.assertFalse(self.hub.calls)

    def test_main_moved(self):
        with chdir("../upstream"):
            GIT("commit","--allow-empty","-m","next")
            GIT("push",str(Path("../bare.git").resolve()),"main")
        with self.assertRaisesRegex(RuntimeError, "main differ"):
            rel.run(VERSION,False)
        self.assertFalse(GIT("tag","--list"))

    def test_conflicting_tag(self):
        GIT("tag",TAG,"HEAD^")
        with self.assertRaisesRegex(RuntimeError, "Local tag"):
            rel.run(VERSION,False)
        GIT("push","origin",TAG)
        GIT("tag","-d",TAG)
        with self.assertRaisesRegex(RuntimeError, "Remote tag"):
            rel.run(VERSION,False)
        self.assertFalse(GIT("tag","--list"))

    def test_wrong_asset(self):
        self.hub.binary = b"unrelated"
        with self.assertRaisesRegex(RuntimeError,"size differs"):
            rel.run(VERSION,False)
        self.assertEqual(self.hub.binary, b"unrelated")
        self.assertTrue(self.hub.draft)


if __name__=="__main__":
    unittest.main()
