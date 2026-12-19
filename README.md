# Secrets of Meditation

**0.10.2** · Android · [GNU GPL v3](COPYING)

An offline guided meditation timer with customizable practices, reminders and a silent timer. Free of charge, without accounts, ads or tracking.

## Installation

The release file is `app.secrets-of-meditation.com-0.10.2.apk`. Install it on Android 8.0 or later. Look for **Meditation** in the launcher. Settings and practice data stay on the device.

Build 24 updates the earlier build 23 of 0.10.2 in place. Both use `com.secrets_of_meditation.app.restore` and the same preview certificate. Install over the existing copy to keep its data. The older 0.10.1 installation has a different application ID, `com.secrets_of_meditation.app.preview`. If both are installed, check the version in Settings → About before removing either. Removing an installation can erase its local records.

## Project guide

- [Design](DESIGN.md) and [practice principles](PHILOSOPHY.md)
- [Changelog](CHANGELOG.md), [roadmap](ROADMAP.md) and [handover](HANDOVER.md)
- [Verification results and checksums](VERIFICATION.md)

## Exchanging updates

GitHub hosts the source at [renasboy/app.secrets-of-meditation.com](https://github.com/renasboy/app.secrets-of-meditation.com). A full Git bundle is an offline copy. Start from the release tag for a matching build. Keep APKs and bundles in the local `DOWNLOADS/` directory, which Git ignores.

To make a standalone backup of the current release from a checkout on `main`, include its branch, HEAD and version tag. Git bundles include committed history. Check the history for private material before sharing.

```bash
mkdir -p DOWNLOADS
git bundle create DOWNLOADS/app.secrets-of-meditation.com-0.10.2.bundle main HEAD refs/tags/v0.10.2
git bundle verify DOWNLOADS/app.secrets-of-meditation.com-0.10.2.bundle
```

For later updates from a shared base, run the following from a clean main branch. Substitute the next release filename. This leaves tags and the origin remote alone.

```bash
update=./DOWNLOADS/app.secrets-of-meditation.com-0.11.0.bundle
git bundle verify "$update" &&
git fetch --no-tags "$update" main &&
git log --oneline HEAD..FETCH_HEAD &&
git merge --ff-only FETCH_HEAD
```

If the fast-forward fails, inspect the differing histories with `git log --oneline --left-right HEAD...FETCH_HEAD`. Check the release tag before publishing it. See [Git bundles](https://git-scm.com/docs/git-bundle).

## Two ways to rebuild

- **Preservation build** reproduces the app delivered as 0.10.2. The original compiled program is in `bootstrap/classes.dex`. UI and audio come from `app/src/main/assets`. The Android resource table retains its original IDs. The manifest retains the original launcher label and updates the application ID and version. Kotlin edits do not affect this build.
- **Editable build** uses the reconstructed Kotlin in `app/src/main/java`. Use this for future development. The Kotlin was reconstructed from the supplied APK and the older 0.5.1 project. It is a working reconstruction. The original Kotlin files were unavailable. The UI, icons and audio are the recovered assets. The app classes in `reference/` retain the disassembled 0.10.1 code for comparison. See [verification](VERIFICATION.md) for what has been tested.

The application is offline. The development tools can need downloads. For the command-line builds on Linux use JDK 21, Python 3, Android platform 35 and Build Tools 35 with `aapt2`, `zipalign` and `apksigner` on PATH. The editable build also requires Kotlin 2.1.20 and a compatible D8. D8 8.9.35 was used for verification. A separate R8 jar overrides the SDK's D8 when R8_JAR is set. Use absolute paths.

```bash
export ANDROID_JAR="$ANDROID_HOME/platforms/android-35/android.jar"
export PATH="$ANDROID_HOME/build-tools/35.0.0:$PATH"
mkdir -p build
python3 bootstrap/repack.py "$ANDROID_JAR" build/preserved-unsigned.apk
```

For the editable build, set R8_JAR to the location of [the tested R8 jar](https://dl.google.com/dl/android/maven2/com/android/tools/r8/8.9.35/r8-8.9.35.jar) if needed. The jar's SHA-256 is `204b2fc2b0f4e888dc0ef748b58090def1bf4185068d36abbb94841dbc7107a8`. Then run the following.

```bash
./build-local.sh
./tests/check-engine.sh
```

This produces `build/local/editable-unsigned.apk`. Gradle files are included for Android Studio. The debug build adds a further `.dev` suffix for independent development. The Gradle path was not tested during recovery.

## Keep the preview key private

The separate file `Meditation-Preview-Key.tar.gz.age` contains a PKCS#12 keystore (alias `recovery`) and its generated password. Keep a second copy of this encrypted file and a secure backup of the matching SSH private key. The encrypted backup requires the private key for the specific SSH public key supplied during recovery. The public key fingerprint is `SHA256:lz5Z0nCCaybB1DSI9P+bZ/AJ+Sx6ik4SfQEgqrHgCfM`. Neither the private SSH key nor decrypted signing material belongs in a chat, a Git repository or a shared folder.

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

The older desktop narration files under `tools/` are included as a reference. Their catalogue predates 0.10.1 and does not cover every final clip. Building either app uses the recovered Ogg files directly. The optional generator uses Bella 30%, Nicole 70%, speed 0.78.

The proposed changes from the first hour-long Detailed session are saved as [next-session notes](NEXT.md). They have no effect on 0.10.2.
