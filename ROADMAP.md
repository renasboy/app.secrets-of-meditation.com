# Roadmap

The app is feature complete for the planned release. Protect the current interface and practice flow. The next work is listening, testing and correcting specific issues.

## Current checkpoint

- [x] Preserve 0.10.1 separately as the reference for 0.10.2.
- [x] Build the reconstructed source and compare engine outputs against the original.
- [x] Put the design decisions, testing instructions and project handover under version control.
- [x] Confirm that the owner installed the initial 0.10.2 build on Android and reported the same experience as 0.10.1.
- [x] Build 0.11.0 from Kotlin on the current upstream history and check the package and signing certificate against build 24.
- [x] Verify the 0.11.1 timer and duration gestures with simulated touch in both themes.
- [ ] Verify the upgrade on Android. Confirm saved volumes, practice time, presets and reminders.

## Next listening pass

The [0.11.1 listening guide](NEXT.md) lists the implemented changes and exact checkpoints. Automated timing checks passed for all twelve combinations below. The table tracks listening on a real device.

## Test matrix

Record actual results here after each round. A dash means no result recorded for the next build. Include preparation and closing in the elapsed time.

| Complete | Minimal | Moderate | Detailed |
| --- | --- | --- | --- |
| 15 min | — | — | — |
| 30 min | — | — | — |
| 45 min | — | — | — |
| 60 min | — | — | — |

Check the shortest combination for crowded narration. Also test a single exercise, reversed scan, reordered practice, silent timer, custom duration, a background mix and reminders across midnight. Check pause after headphone removal or audio interruption, seek and resume, completion at 00:00 and screen lock. Verify time credited after a seek.

## Before distribution

Confirm the production application ID and signing arrangement before the first store release. Check the recording credits and redistribution terms, privacy declarations, accessibility, device compatibility and current store testing requirements. Keep all private key material outside the repository. Additional languages can wait until the English version is settled.
