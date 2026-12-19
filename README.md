# Secrets of Meditation

**0.11.1** · Android · [GNU GPL v3](COPYING)

An offline guided meditation timer with customizable practices, reminders and a silent timer. Free of charge, without accounts, ads or tracking.

## Installation

The release file is `app.secrets-of-meditation.com-0.11.1.apk`. Install it on Android 8.0 or later. Look for **Meditation** in the launcher. Settings and practice data stay on the device.

Build 26 uses the same application ID and preview certificate as 0.10.2 and 0.11.0. Install over either version to keep saved practices, volumes and reminders. A fresh install starts at 85% voice, 50% chime, 45% AUM and 35% background. The old 0.10.1 preview is a separate installation.

## Project guide

[Agent instructions](AGENTS.md) · [Documentation and screens](docs/README.md) · [Current workflow](docs/development/WORKFLOW.md) · [Fresh chat prompt](docs/START-HERE.md)

- [Design](DESIGN.md) and [practice principles](PHILOSOPHY.md)
- [Changelog](CHANGELOG.md), [roadmap](ROADMAP.md) and [handover](HANDOVER.md)
- [Verification results and checksums](VERIFICATION.md)

## Exchanging updates

Test the signed candidate on a phone first. After approval, the maintainer receives a Git bundle with a lightweight version tag on its main commit. Keep the bundle and the tested APK together in the ignored `DOWNLOADS/` directory. For example, 0.11.1 uses `app.secrets-of-meditation.com-0.11.1.bundle` and `app.secrets-of-meditation.com-0.11.1.apk`.

### Local scripts

Use [the current workflow](docs/development/WORKFLOW.md) for signing, bundling and publication. The repository includes all three scripts. Release artifacts belong under `releases/`. For a documentation-only handover, use ordinary Git fetch and fast-forward. Keep application release tags reserved for approved APKs.

### Publishing an approved version

Use Git, Python 3 and GitHub CLI. Authenticate once with `gh auth login` and make sure Git can push to origin. Leave the **Prepare release** workflow enabled. A local check with `./release.sh 0.11.1 --dry-run` verifies the bundle and APK without moving branches or tags or contacting GitHub.

For a real release, run one command from main with the approved version number.

```bash
./release.sh 0.11.1
```

The script fast-forwards main and pushes main and the approval tag together. Actions prepares the draft and notes. The script waits, uploads the exact signed APK, downloads the asset for a size and SHA-256 check, and publishes only after verification. Versions beginning with 0 are marked as prereleases. The script prints the public link after GitHub confirms publication. Signing stays separate. Only Git history, the tag and the approved APK are sent.

If interrupted, rerun the same command. Matching uploads are reused. The script stops on a conflicting asset, mismatched tag, checksum failure or diverging history. Check Actions if no draft appears within five minutes. To recreate a missing draft after a failed run, dispatch **Prepare release** on main with the existing tag as input.

For later versions the script also imports the new approved bundle, so the first-use commands can be skipped.

## Build from Kotlin

Use `app/src/main/java` for current development. The Kotlin was reconstructed from a working APK and an earlier source snapshot. The disassembled 0.10.1 code in `reference/` and the preservation tools in `bootstrap/` are historical. Reproduce the old build only from the `v0.10.2` checkout. The command-line build uses the current sources and bundled audio.

The application is offline. The development tools can need downloads. For the command-line builds on Linux use JDK 21, Python 3, Android platform 35 and Build Tools 35 with `aapt2`, `zipalign` and `apksigner` on PATH. The editable build also requires Kotlin 2.1.20 and a compatible D8. D8 8.9.35 was used for verification. A separate R8 jar overrides the SDK's D8 when R8_JAR is set. Use absolute paths.

```bash
export ANDROID_JAR="$ANDROID_HOME/platforms/android-35/android.jar"
export PATH="$ANDROID_HOME/build-tools/35.0.0:$PATH"
```

For the editable build, set R8_JAR to the location of [the tested R8 jar](https://dl.google.com/dl/android/maven2/com/android/tools/r8/8.9.35/r8-8.9.35.jar) if needed. The jar's SHA-256 is `204b2fc2b0f4e888dc0ef748b58090def1bf4185068d36abbb94841dbc7107a8`. Then run the following.

```bash
./build-local.sh
./tests/check-engine.sh
node tests/settings.cjs
python3 tests/test_release.py -v
```

The build produces `build/local/editable-unsigned.apk`. The two additional test commands use Node and Python 3.11+ respectively. Publishing tests use temporary local Git repositories and a simulated GitHub API. Gradle files are included for Android Studio. The debug build adds a further `.dev` suffix for independent development. The Gradle path was not tested during recovery.

## Keep the preview key private

The separate file `Meditation-Preview-Key.tar.gz.age` contains a PKCS#12 keystore (alias `recovery`) and its generated password. Keep a second copy of this encrypted file and a secure backup of the matching SSH private key. The encrypted backup requires the private key for the specific SSH public key supplied during recovery. Neither the private SSH key nor decrypted signing material belongs in a chat, a Git repository or a shared folder.

With [age](https://github.com/FiloSottile/age) and JDK keytool installed, this optional local check uses a temporary private directory and removes its extracted files on exit. Substitute the corresponding private key path if different.

```bash
./tests/check-key.sh ./DOWNLOADS/Meditation-Preview-Key.tar.gz.age ~/.ssh/id_ed25519
```

The signed preview APK already has everything needed to install. If the working copy of the signing key is ever lost, sign a trusted unsigned preview locally. In Bash, from the project root, the following example signs the editable build. For the frozen preservation build, substitute `build/preserved-unsigned.apk`. Change the backup filename if it is stored elsewhere. A subshell keeps the temporary directory and cleanup local to this operation.

```bash
(
set -eo pipefail
umask 077
backup=./DOWNLOADS/Meditation-Preview-Key.tar.gz.age
identity="$HOME/.ssh/id_ed25519"
./tests/check-key.sh "$backup" "$identity"
keys=$(mktemp -d "$HOME/meditation-signing.XXXXXXXX")
trap 'rm -rf -- "$keys"' EXIT
age -d -i "$identity" "$backup" |
    tar -xz -C "$keys" --no-same-owner -- preview.p12 password
apksigner sign --ks "$keys/preview.p12" --ks-pass "file:$keys/password" \
    --v4-signing-enabled false --out build/check.apk build/local/editable-unsigned.apk
apksigner verify --verbose --print-certs build/check.apk
)
```

Check the certificate SHA-256 against [verification](VERIFICATION.md). Keep the encrypted original. The preview key is for direct test installs. Before public distribution, set up [Play App Signing](https://developer.android.com/studio/publish/app-signing) with a separate upload key under the author's control. A Git `.bundle` is a source archive. A Play `.aab` is an Android App Bundle.

## License and credits

The project code is licensed under the [GNU General Public License, version 3](COPYING). The full license text is included with the source.

The AUM recording by CarlosCarty is adapted under Creative Commons Attribution 4.0. See the [recording credit and modifications](AUM-Credits.txt). Other recordings and third-party components retain their applicable licenses. The complete third-party rights inventory still needs review before wider distribution.

## Voice recordings

The app plays bundled Ogg Opus clips. The optional Linux desktop generator blends Bella 30% and Nicole 70% at speed 0.78. See [the 0.11.0 lines](notes/voice-0.11.0.json), [the revised Visualization line](notes/voice-0.11.1.json) and [listening notes](NEXT.md). The historical catalogue in tools predates 0.10.1 and covers only part of the narration.

Use a Python 3.11+ environment with `tools/requirements.txt` installed and libseccomp available. Obtain the two model files listed in `tools/models.py` from its model release URL before rendering. The generator verifies their checksums, blocks socket access before loading the voice libraries and disables runtime telemetry. It exits if it cannot apply the filter.

```bash
python3 tools/generate.py tools/models notes/voice-0.11.1.json
```

Output goes to `tools/clips/`. Existing WAVs are skipped. Move any previous takes aside before a new recording. Encode each accepted take as mono Opus using FFmpeg with `-ar 24000 -c:a libopus -application voip -b:a 32k -vbr on -map_metadata -1`. Recheck spacing against the actual encoded durations.
