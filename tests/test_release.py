"""Real local Git history with a GitHub API double. No network or signing key."""
from contextlib import chdir, redirect_stdout
import hashlib
from io import StringIO
import json
from pathlib import Path
import shutil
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
        self.pending = 1
        self.processing = 1

    def __call__(self, tool, *args, **kw):
        if tool == "git":
            if args[0] == "remote":
                assert GIT(*args).endswith("/bare.git")
                return f"git@github.com:{rel.REPO}.git".encode()
            if args[0] == "push":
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
            GIT("push",str(base/"bare.git"),"main")
            Path("checksums").mkdir()
            (Path("checksums")/(APK+".sha256")).write_text(hashlib.sha256(PAYLOAD).hexdigest()+"  "+APK+"\n")
            GIT("add","checksums")
            GIT("commit","-m","candidate")
            GIT("tag", TAG)
            GIT("bundle","create", str(base/"test.bundle"),"main",TAG)
        GIT("clone",str(base/"bare.git"),"work")
        self.enterContext(chdir("work"))
        Path("DOWNLOADS").mkdir()
        shutil.copyfile(base/"test.bundle", "DOWNLOADS/"+FILE+".bundle")
        self.apk = Path("DOWNLOADS") / APK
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
        self.apk.write_bytes(b"other")
        with self.assertRaisesRegex(RuntimeError,"checksum mismatch"):
            rel.run(VERSION,False)
        self.assertEqual(before,GIT("rev-parse","HEAD"))
        self.assertFalse(GIT("tag","--list"))
        self.assertFalse(self.hub.calls)

    def test_missing_approval(self):
        with chdir("../upstream"):
            GIT("bundle", "create", "../work/DOWNLOADS/"+FILE+".bundle", "main")
        with self.assertRaisesRegex(RuntimeError,"Missing approval"):
            rel.run(VERSION,False)
        self.assertFalse(self.hub.calls)

    def test_wrong_asset(self):
        self.hub.binary = b"unrelated"
        with self.assertRaisesRegex(RuntimeError,"size differs"):
            rel.run(VERSION,False)
        self.assertEqual(self.hub.binary, b"unrelated")
        self.assertTrue(self.hub.draft)


if __name__=="__main__":
    unittest.main()
