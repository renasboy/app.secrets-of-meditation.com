# Roadmap

The app is feature complete for the planned release. Protect the current interface and practice flow. The next work is listening, testing and correcting specific issues.

## Current checkpoint

- [x] Preserve 0.10.1 separately as the reference for 0.10.2.
- [x] Build the reconstructed source and compare engine outputs against the original.
- [x] Put the design decisions, testing instructions and project handover under version control.
- [x] Confirm that the owner installed the initial 0.10.2 build on Android and reported the same experience as 0.10.1.
- [ ] Verify the update from build 23 to 24 on a phone. Check that the launcher shows **Meditation** and existing app data is retained.
- [ ] Start the next development build from the owner's current main branch. Confirm that the editable build updates version 0.10.2 and retains preferences, saved practices and reminder data.

## Next listening pass

The working version target is 0.11.0. Treat these items as pending. See [the complete review](NEXT.md) and [the draft phrases](notes/voice-draft.json).

1. Set fresh-install defaults to 85% voice, 50% chime, 45% AUM and **35% background**. Test both a fresh installation and an upgrade. Preserve explicit volume choices, including zero, and account for legacy defaults that may never have been written.
2. Keep preparation. In Detailed body scan, test a short tension-release cue after the hips, shoulders, back, jaw and area around the eyes, with room for silence.
3. Rename Focus Attention to Visualization in the interface and engine together. Preserve numeric IDs and saved plans. Try the inhalation cue, upward imagery, below-navel phrasing and pauses at the crown.
4. Refine the mind instructions. Listen for space around the last AUM repetitions. Test one or two quieter repetitions after quiet rest with several seconds before the chime.
5. Keep the palms together in closing. Give one invitation to bow three times in gratitude. Keep “Thank you.”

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
