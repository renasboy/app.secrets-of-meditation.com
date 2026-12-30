# Development, testing and delivery

The owner uses Debian and tests APKs directly. See [the build prerequisites](../../README.md), [test history](../../VERIFICATION.md) and [listening checkpoints](../../NEXT.md). Prefer the command-line build on older hardware. A fresh chat may lack Android tools and the previous signing workspace.

## Build and test

Use JDK 21, Kotlin 2.1.20, Android platform and Build Tools 35, D8, Bash and Python. Keep app/build.gradle and build-local.sh in sync. The current preview is build 26, package com.secrets_of_meditation.app.restore, minimum API 26. The .dev build installs separately. The historical bootstrap ignores edited Kotlin.

```bash
./build-local.sh
./tests/check-engine.sh
node tests/settings.cjs
node tests/touch.cjs
python3 tests/test_release.py -v
```

The touch and screen tests use Playwright with Chromium. The release simulation needs Python 3.11+. Run tests/screens.cjs with the source and extracted APK UI directories. Review changed cue timing before replacing a regression checksum. Recheck 15, 30, 45 and 60 minutes at each guidance level, silent practice, reordered and isolated exercises, old presets and volume migration. On a phone verify screen lock, background audio, seeking, dimming, interruptions, reminders across midnight and restart. Report which checks were actually run.

## Sign and test first

Preserve the preview certificate pinned in [sign.sh](../../sign.sh). APKs must use the same application ID and signing identity for updates. Never invent a replacement key. No credentials are in this handover. Never request an SSH private key or decrypted signing files. A public SSH key can encrypt the age backup. Only the matching private key can decrypt it.

If no authorized keystore is available, deliver the unsigned build as `releases/app.secrets-of-meditation.com-VERSION-unsigned.apk`. The owner can sign locally with age, Android build tools and the existing encrypted backup. Set MEDITATION_BACKUP to the local path of the .age archive and optionally MEDITATION_IDENTITY to the private key path. This checkout requires the backup path explicitly. The default identity is ~/.ssh/id_ed25519. The script also accepts build/local/editable-unsigned.apk. Substitute the actual approved version for VERSION in commands.

```bash
./sign.sh VERSION
```

Skip local signing when given an already signed APK matching the preview certificate. Install over the prior preview. Test before approving. Keep production credentials under owner control and separate from preview signing.

## After approval

Use the signed APK from `./sign.sh VERSION` in `releases/`. Confirm the tested app corresponds to the current source on a clean main branch. The local check verifies the preview certificate, package ID, version name and build number and prints the signed APK SHA-256. Compare this with the hash from signing. If `checksums/app.secrets-of-meditation.com-VERSION.apk.sha256` exists, its contents must match the output of `sha256sum` with the bare APK filename.

```bash
./release.sh VERSION --dry-run
```

The owner runs `./release.sh VERSION` to publish. This requires authenticated GitHub CLI, push access to origin, and the enabled Prepare release workflow. The publisher checks that main matches GitHub and pushes only the lightweight version tag. It waits for the draft, uploads the verified snapshot, downloads the asset, verifies its size and SHA-256, then publishes. Versions beginning with 0 are prereleases. Retry the same command after an interruption. Keep published tags fixed and investigate any conflicting asset.

Run `python3 tests/test_release.py -v` for local Git simulations with simulated Android tools and GitHub responses.
