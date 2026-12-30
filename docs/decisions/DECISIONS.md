# Decisions and reasons

Use this record to settle ambiguous design questions. Later explicit corrections supersede earlier experiments. Keep proposals in [Ideas](IDEAS.md). For new approvals record the decision, reason, affected files and how it was verified.

| Area | Decision | Reason and alternatives considered |
|---|---|---|
| Purpose | Android guided meditation with a silent timer. Leave the booklet, gallery and social media on the web. | The owner practices daily and wants to start without reading or configuring a dashboard. |
| Access | Free forever, no account, ads, upselling, avatars, tracking or hidden conditions. All playback assets bundled. | Airplane mode and privacy are basic use cases. Keep local aggregate minutes only. |
| Brand | Full title Secrets of Meditation. Launcher label Meditation. Simple launcher A with delicate branches. | Fits a phone launcher. A was explicitly chosen after a typing correction. No recovery suffix. |
| Interface | One Start session action, visible theme switch, concise Practice and Guidance rows. | The early prototype’s full-width button lists made navigation confusing. Preserve the custom panels and icons. |
| Duration | Five equal choices with quarter clocks and “min”. Other recalls the custom duration, 15–180 minutes. | A short unit and readable label work across ages. The whole practice must fit a busy person's calendar. |
| Sequence | Preparation includes warm-up. Optional bookends stay at the ends. Move the four exercises by dragging or explicit alternatives. | No bell interrupts warm-up. No mandatory posture, philosophy or sequence. |
| Allocation | Fixed total. Dragging a boundary transfers seconds between neighbors. Respect minimums. | Moving one exercise should not silently resize the rest. Keep the legend in session order. |
| Silence | Keep rows stationary when the silent switch is used. Retain the former selection. | The timer has value for long independent sits. A silent timer still has an end cue when enabled. |
| Presets | Custom before Suggested, each sorted by duration. Suggested entries are protected. Changing duration selects a normal practice rather than scaling a preset. | Presets are reusable time commitments. Global guidance and exercise overrides stay independent of them. |
| Guidance | Minimal, Moderate, Detailed. Show three aligned dots with one to three filled. Allow manual, ask or automatic reduction. | A new meditator may prefer little speech. Avoid ranks, streaks, badges and penalties. |
| Meditation | Move from the physical to the subtle through actions anyone can try. | Witness consciousness, forced emptiness and religious labels can frustrate beginners. Distraction itself belongs to practice. |
| Voice | Whole utterances, with real gaps. Preserve the Bella/Nicole blend. | Bella alone could startle after silence. Nicole alone could be too slow. Word-by-word assembly and rapid breath commands sounded mechanical. |
| Chimes | After preparation, at exercise transitions and before closing. No initial bell and no bell after “Thank you.” | Chimes orient someone still immersed. A bell after opening the eyes came too late. |
| AUM | CarlosCarty sample, only in Mind scan. Use one clip repeatedly with gain changes and quiet rest. | Synthesized trials were robotic or lost the opening vowel. The sample sounded balanced. Keep credits. |
| Ambience | Independent low-level nature sound, intermittent varied playback. Muted speaker for Silence everywhere. | The face and hand symbol became hard to read at small sizes. Ocean-like forest noise led to separate Birds and Wind. |
| Reminders | Opt-in, preset-based, short weekday labels, optional lead time. | Support a chosen routine without nagging. Reminders belong in Settings. |
| Interruptions | Continue when locked or switching apps. Pause on headphone disconnect or audio focus loss. Confirm ending. | Avoid surprising playback and accidental termination. Low battery alone should not end a practice. |
| Release | Test an APK before tagging. Keep the matching source, signing identity and checksum recoverable. | A broken conversation previously cost access to source. Git history and owner-controlled backups are essential. |

Avoid introducing a file picker, mandatory onboarding, breathing animation, continuous narration, extra configuration for inhalation ratios or artwork in the timer. Reconsider only with a specific need.

## 0.12.0 listening candidate

After the 60-minute trials, separate boundary bells from custom intervals. A stored 15 becomes a custom 15. Keep the final timer bell unless Off is selected. Custom intervals still skip protected passages and nearby speech. Check the Minimal body scan with Between exercises selected.

Use the upward arm transition only when approaching the neck or head from the hands. On the way down, follow the arms toward the hands. Pick the cue from adjacent body labels on each pass. Leave eight seconds from the body label onset to an exhale reminder. Long practices with AUM enabled use three return chants when at least 115 seconds remain after the main series. Short manual allocations retain the shorter fallback.

After 3,000 completed minutes invite independent practice before thanks in three completed guided sessions where the cue starts with voice volume above zero. Silent timers, skipped cues and sessions without Closing do not consume invitations. These are listening choices awaiting device feedback.

## 0.13.0 listening candidate

Keep the existing time slots when omitting Minimal cues and the 15-minute Moderate column. The upward transition stays silent in Minimal. The reverse transition remains. Use the full exhale cue for the first three scheduled reminders across both passes, then the short master. Use the breath-cycle prefix only below and at the navel. Move the instruction to lower the hands two seconds later within Preparation.
