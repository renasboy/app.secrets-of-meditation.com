#!/usr/bin/env python3
"""Run from the checkout root with ./release.sh VERSION [--dry-run]."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess as sp
import sys
import tempfile
import time

NAME = "app.secrets-of-meditation.com"
REPO = "renasboy/" + NAME
API = "repos/" + REPO + "/releases"
POLL = 5
TIMEOUT = 300


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


def command(*args, label="", timeout=90):
    # No shell expansion. Capture diagnostics so a failed CLI never dumps auth data.
    with sp.Popen(args, stdout=sp.PIPE, stderr=sp.PIPE, stdin=sp.DEVNULL) as child:
        start = time.monotonic()
        try:
            while True:
                try:
                    output, _ = child.communicate(timeout=5)
                    break
                except sp.TimeoutExpired:
                    elapsed = int(time.monotonic() - start)
                    require(elapsed < timeout, (label or args[0]) + " timed out.")
                    if label:
                        print(f"      {label} … {elapsed}s")
        except BaseException:
            child.kill()
            child.communicate()
            raise
        require(child.returncode == 0, (label or " ".join(args[:2])) + " failed.")
        return output


def git(*args, **kw):
    return command("git", *args, **kw).decode().strip()


# Same preview identity as sign.sh. Verify the exact snapshot used for upload.
CERT = "319694f3edba2a4d6b8febe7237fbf79c7a79cde19c3231166f899190264a045"


def verify_apk(apk, version, code):
    report = command("apksigner", "verify", "--verbose", "--print-certs", str(apk),
                     label="Checking the APK signature (use the signed output of sign.sh)").decode().splitlines()
    require("Number of signers: 1" in report and
            f"Signer #1 certificate SHA-256 digest: {CERT}" in report,
            "Expected the single Meditation preview signing certificate.")
    aapt = shutil.which("aapt2") or "aapt"
    info = command(aapt, "dump", "badging", str(apk), label="Reading APK metadata").decode()
    package = next((line for line in info.splitlines() if line.startswith("package: ")), "")
    require("name='com.secrets_of_meditation.app.restore'" in package.split(),
            "Wrong APK application ID.")
    require(f"versionName='{version}'" in package.split() and f"versionCode='{code}'" in package.split(),
            "APK version or build number differs from main.")


def approved(version, tag, dest):
    file = Path("releases") / f"{NAME}-{version}.apk"
    require(file.is_file(), f"Missing {file}. Run ./sign.sh {version} first.")
    require(git("branch", "--show-current") == "main", "Switch to main first.")
    require(not git("status", "--porcelain", "--untracked-files=no"), "Commit or stash local edits first.")
    target = git("rev-parse", "HEAD")
    gradle = git("show", f"{target}:app/build.gradle")
    require(re.search(rf"""(?m)^\s*versionName\s+['"]{re.escape(version)}['"]\s*$""", gradle),
            "Requested version differs from main's app/build.gradle.")
    code = re.search(r"(?m)^\s*versionCode\s+(\d+)\s*$", gradle)
    require(code, "Cannot read versionCode from app/build.gradle.")
    if git("tag", "--list", tag):
        require(git("rev-parse", "refs/tags/" + tag) == target, f"Local tag {tag} differs. Stopping.")
    data = file.read_bytes()
    require(data, "Signed APK is empty.")
    sha = hashlib.sha256(data).hexdigest()
    checksum = Path("checksums") / (file.name + ".sha256")
    if checksum.exists():
        require(checksum.read_text().strip() == f"{sha}  {file.name}", "APK checksum mismatch.")
    apk = dest / file.name
    apk.write_bytes(data)
    verify_apk(apk, version, code.group(1))
    print(f"      {tag} at {target[:12]} · {len(data)/1048576:.2f} MiB · SHA-256 {sha}")
    return target, apk, sha


def wait_for(label, query, hint):
    start = time.monotonic()
    while True:
        result = query()
        if result:
            return result
        elapsed = int(time.monotonic() - start)
        require(elapsed < TIMEOUT, hint)
        print(f"      Waiting for {label} … {elapsed}s")
        time.sleep(POLL)


def find_release(tag):
    rows = json.loads(command("gh", "api", API + "?per_page=100", label="Checking releases on GitHub"))
    matches = [r for r in rows if r["tag_name"] == tag]
    require(len(matches) <= 1, "Multiple releases match this tag. Check GitHub Releases.")
    return matches[0] if matches else None


def get_asset(release, name):
    assets = release["assets"]
    require(all(a["name"] == name for a in assets) and len(assets) <= 1,
            "Unexpected assets on this release. Review them before continuing.")
    return assets[0] if assets else None


def publish(version, tag, apk, sha):
    print("[3/6] Waiting for the GitHub Actions draft")
    release = wait_for("the draft", lambda: find_release(tag),
        f"Draft unavailable. Check Actions → Prepare release. To retry the workflow, use main with input {tag}.")
    rid = release["id"]
    existing = get_asset(release, apk.name)
    print(f"[4/6] Attaching {apk.name}")
    if existing is None:
        require(release["draft"], "Already published without this APK. Check GitHub Releases.")
        command("gh", "release", "upload", tag, str(apk), "--repo", REPO,
                label="Uploading the APK", timeout=TIMEOUT)
    else:
        print("      Found an existing asset. Checking it without overwriting it.")

    def uploaded():
        current = find_release(tag)
        if not current:
            return None
        require(current["id"] == rid, "The release changed during upload.")
        asset = get_asset(current, apk.name)
        return asset if asset and asset["state"] == "uploaded" else None

    print("[5/6] Checking the uploaded bytes on GitHub")
    asset = wait_for("GitHub to finish the upload", uploaded, "The APK is still incomplete. Inspect the draft.")
    require(asset["size"] == apk.stat().st_size, "Uploaded size differs. Check the release asset.")
    remote = command("gh", "api", "-H", "Accept: application/octet-stream", f"{API}/assets/{asset['id']}",
                     label="Downloading for verification", timeout=TIMEOUT)
    require(hashlib.sha256(remote).hexdigest() == sha, "Uploaded SHA-256 differs. Check the release asset.")
    print("      Size and SHA-256 match the approved APK.")
    current = find_release(tag)
    require(current and current["id"] == rid and (get_asset(current, apk.name) or {}).get("id") == asset["id"],
            "The release asset changed. Rerun verification.")
    if current["draft"]:
        print("[6/6] Publishing " + version)
        command("gh", "api", "-X", "PATCH", f"{API}/{rid}", "-F", "draft=false",
                "-F", "prerelease=" + ("true" if version.startswith("0.") else "false"),
                label="Publishing the verified release")
    else:
        print("[6/6] Already published. No changes needed.")

    def visible():
        final = find_release(tag)
        if not final or final["draft"]:
            return False
        last = get_asset(final, apk.name)
        require(final["id"] == rid and last and last["id"] == asset["id"] and last["state"] == "uploaded",
                "The published asset is different. Inspect GitHub Releases.")
        return True

    wait_for("publication", visible, "Could not confirm publication.")
    print(f"Done · https://github.com/{REPO}/releases/tag/{tag}")


def run(version, dry_run):
    require(re.fullmatch(r"[0-9]+\.[0-9]+\.[0-9]+", version), "Use a numeric version such as 0.13.0.")
    tag = "v" + version
    with tempfile.TemporaryDirectory() as folder:
        print("[1/6] Checking main and the signed APK")
        target, apk, sha = approved(version, tag, Path(folder))
        if dry_run:
            print("Dry run complete. Branch, tags and GitHub are unchanged.")
            return
        allowed = {prefix + REPO + suffix for prefix in ("https://github.com/", "git@github.com:",
                   "ssh://git@github.com/") for suffix in ("", ".git")}
        origin = git("remote", "get-url", "--push", "--all", "origin")
        require(origin in allowed,
                f"Expected a single origin for github.com/{REPO}.")
        command("gh", "auth", "status", "--hostname", "github.com", label="GitHub login check (gh auth login)")
        print(f"[2/6] Checking GitHub main and pushing {tag} to {REPO}")
        ref = "refs/tags/" + tag
        refs = {name: oid for oid, name in (line.split() for line in
                git("ls-remote", "--refs", origin, "refs/heads/main", ref).splitlines())}
        require(refs.get("refs/heads/main") == target,
                "Local and GitHub main differ. Sync main and confirm the tested version before retrying.")
        require(ref not in refs or refs[ref] == target, f"Remote tag {tag} differs. Stopping.")
        if not git("tag", "--list", tag):
            git("update-ref", ref, target, "")
        require(git("rev-parse", ref) == target, "Wrong tag target.")
        git("push", "--no-follow-tags", "origin", f"{target}:{ref}",
            label="Pushing the release tag (check origin and Git credentials)")
        publish(version, tag, apk, sha)


if __name__ == "__main__":
    sys.stdout.reconfigure(line_buffering=True)
    options = argparse.ArgumentParser(prog="./release.sh", description=__doc__)
    options.add_argument("version", help="Numeric version, e.g. 0.13.0")
    options.add_argument("--dry-run", action="store_true", help="Check locally without updating branches, tags or GitHub")
    args = options.parse_args()
    os.environ.update(GH_HOST="github.com", GH_PROMPT_DISABLED="1", GIT_TERMINAL_PROMPT="0")
    try:
        run(args.version, args.dry_run)
    except (RuntimeError, ValueError, OSError, KeyError, KeyboardInterrupt) as exc:
        print(f"Stopped. {exc or 'Interrupted.'} Check the last step and rerun the same command.", file=sys.stderr)
        sys.exit(1)
