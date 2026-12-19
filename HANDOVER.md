# Continuing Secrets of Meditation

**Read this first after changing computers or chats.** This is an offline Android guided meditation app by Ego Programus. The repository name is `app.secrets-of-meditation.com`. Use the owner's current Git history as the starting point.

## Current handover

This documentation-only checkpoint starts at GitHub main `b454b55` (Sign Script), following the owner's rewritten 0.11.1 history. The existing app tag points at `76798c8`. Old chat hashes are obsolete. No app build, new tag or release is needed to incorporate these docs. If this bundle is ahead of GitHub, keep its docs when continuing. Check for newer upstream commits before editing.

Read [AGENTS.md](AGENTS.md) and [the documentation map](docs/README.md). Keep communication short.

Known issue: the release test fixture still uses DOWNLOADS instead of releases. See [the verified diagnosis](docs/development/WORKFLOW.md#known-test-mismatch-at-handover). Fix those test paths in the next code update.

The owner tests on Android and uses Debian. The S24 FE was the main test phone. The S8 also ran the app, with some scrolling and harder duration dragging. Larger invisible targets and wake-and-drag were subsequently implemented. The owner approved 0.11.1. No blanket device or store certification is implied.

## What to do next

1. Use the relevant parts of [CHANGELOG.md](CHANGELOG.md), [ROADMAP.md](ROADMAP.md), [DESIGN.md](DESIGN.md) and [PHILOSOPHY.md](PHILOSOPHY.md). Use [README.md](README.md) for builds and signing.
2. Check the branch, status, latest commit, remotes and tags. Record the base commit in the handoff for the next build. Preserve local changes, including the owner's `DOWNLOADS/` ignore rule. A Git bundle contains committed history. It omits uncommitted edits and untracked files.
3. Version 0.11.1 uses build 26 with the same preview certificate, application ID and launcher label **Meditation** as build 24. Check [the listening plan](NEXT.md) before revising it. Only tag and bundle an APK after explicit approval. Preserve silence, pacing and the approved interface.
4. Use the editable Kotlin build for development. The bootstrap process packages the old compiled code. It will silently ignore Kotlin changes. Keep the original bootstrap inputs available to reproduce the baseline.

## Where things live

| Path | Purpose |
| --- | --- |
| [app/src/main/assets/ui](app/src/main/assets/ui) | Local HTML, JavaScript, CSS, icons and dark and light wordmarks. |
| [app/src/main/assets](app/src/main/assets) | Ready-to-play voice, chime, AUM and ambience clips. Silence is scheduled. |
| [Kotlin sources](app/src/main/java/com/secrets_of_meditation/app) | Main handles WebView and the native bridge. Practice owns the foreground audio service. Clock handles elapsed and active time. |
| [Sequence.kt](app/src/main/java/com/secrets_of_meditation/app/Sequence.kt) and [Timeline.kt](app/src/main/java/com/secrets_of_meditation/app/Timeline.kt) | Section IDs, minimum times, allocation, cue selection, AUM and voice gain. |
| [Storage.kt](app/src/main/java/com/secrets_of_meditation/app/Storage.kt), [Options.kt](app/src/main/java/com/secrets_of_meditation/app/Options.kt) and [Ambience.kt](app/src/main/java/com/secrets_of_meditation/app/Ambience.kt) | Persistence, reminders, guidance progression, chime intervals and nature sounds. |
| [VERIFICATION.md](VERIFICATION.md) and [tests](tests) | Baseline checks, hashes, expected results and limitations. |
| [tools](tools) and [notes](notes) | Offline desktop voice generator and recorded lines. Use docs/audio/voice-text.json for the consolidated reference. Keep original mastered clips unless a specific line changes. |

The persisted section IDs are 0 preparation, 2 body, 3 breathing, 4 visualization, 5 mind, 6 closing and 7 silence. Slot 1 is retired. Warm-up belongs to preparation. The stage strings are also used for matching levels and ambient windows, so test a rename across both layers. The three guidance levels are 0 Minimal, 1 Moderate and 2 Detailed. Default progression thresholds are 300 and 1500 minutes at the respective levels. Manual changes reset level progress. Keep the cumulative time separate.

## Delivering another version

- Keep the preview package `com.secrets_of_meditation.app.restore`. Use a version code greater than 26 for the next version. Check both [app/build.gradle](app/build.gradle) and [build-local.sh](build-local.sh). Keep [bootstrap/repack.py](bootstrap/repack.py) pinned to the recovery version.
- Run the comparison tests on the unchanged base first. Review any intended timeline differences individually. Keep the original test reference available. A successful build or browser rendering does not prove phone behavior.
- Sign preview APKs with the preview certificate from [VERIFICATION.md](VERIFICATION.md). If a new workspace no longer has the keystore, deliver the unsigned APK for local signing with the encrypted backup. Keep the SSH private key and decrypted keystore on the owner's machine. Avoid generating another preview key.
- Update the changelog and outstanding test results. Use the shared filename prefix `app.secrets-of-meditation.com-<version>` for the signed APK and Git bundle. Keep the release title numeric and use a tag such as `v0.11.1`. State the branch, base and tip hashes and limitations. The owner prefers Git bundles to developer ZIPs.
- Once the owner has integrated local edits, base the next delivery on the exact commit from GitHub or the owner's fresh bundle. Keep the source and the tag on the same release commit. See the [update instructions](README.md#exchanging-updates).
- Git identity is `renas`. App credit remains **Ego Programus**. Preserve [AUM-Credits.txt](AUM-Credits.txt) and the existing About screen.
- Use `./releases/` for APKs and release bundles. Store the SHA-256 of the approved APK in `checksums/` using the output of `sha256sum` with the bare filename. Use a lightweight tag on the release commit and include that tag, main and HEAD in the approved bundle. The local publisher runs only on request.
