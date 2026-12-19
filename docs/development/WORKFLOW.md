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

Record the exact signed APK checksum in checksums/ with its bare filename, e.g. run `(cd releases && sha256sum "$name.apk") > "checksums/$name.apk.sha256"` with name set to the filename stem. Commit it with the matching source and documentation. Verify a clean main branch. The owner can generate the full release bundle locally, or receive it already prepared from the matching base.

```bash
./bundle.sh VERSION
./release.sh VERSION --dry-run
./release.sh VERSION
```

The first command packages committed main, HEAD and reachable version tags. It creates a lightweight tag inside an isolated clone and backs up a differing previous bundle. The dry run checks local inputs. The last command publishes and is for the owner unless explicitly authorized. It needs Git push access, authenticated GitHub CLI and the enabled Prepare release workflow. It pushes main and the tag together, waits for the draft, uploads the tested APK, downloads and verifies it, then publishes. Versions beginning with 0 are prereleases. Retry the same command after an interruption. Do not force-push, move published tags or replace a conflicting asset blindly.

A squash changes commit IDs even when the app is identical. Before publication compare trees and regenerate from the owner's actual approved commit if necessary. After publication move forward with a new version. Keep downloads, private files and output packages outside tracked source. Do not use the release script for a documentation-only bundle.

## Known test mismatch at handover

At upstream b454b55, tools/release.py reads releases/ but tests/test_release.py still creates fixtures in DOWNLOADS/. The five release simulations fail as checked in. All five passed in a disposable copy with only those four fixture paths updated. Carry that test correction into the next code change. This documentation snapshot intentionally leaves scripts and tests untouched.
