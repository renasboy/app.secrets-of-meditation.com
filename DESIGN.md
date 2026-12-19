# Design decisions

The approved interface is preserved in [assets/ui](app/src/main/assets/ui). Open the recovered app for comparison before revising a screen. The first screen should let a person begin a complete practice with one tap.

## Visual identity

- Keep the fine-contour wordmark, subtle lettering and simple seated Mandelbrot launcher mark. Use the existing artwork. The visible title is **Secrets of Meditation**. The Android launcher uses the short label **Meditation** so the name fits beneath the icon.
- Keep the two themes, dark teal and light pearl. Use the existing [color variables](app/src/main/assets/ui/s.css). The backgrounds are `#072026` and `#f7f4ec`. The two text colors are `#f6f1e4` and `#132e32`.
- Home and the session timer both have a bordered moon and sun switch. Tapping or swiping changes themes. **System theme** belongs in Settings. **Dim screen during session** is a separate setting.
- Keep the icon, label, value and trailing action aligned across rows. Use a circled selection mark and three aligned guidance dots. Use a muted speaker for silence, an OM symbol for AUM and a stable icon for the Nature sounds row.
- Use concise American English. Keep action labels literal. Use “min” with a number, three letters for weekdays and no thousands separator in practice totals.

## Screen behavior

| Screen | What to preserve |
| --- | --- |
| Home | Settings, wordmark, five equal duration buttons, Practice, Guidance and Start session with play icon. Each preset duration has a quarter, half, three-quarter or full clock face. Other remembers the last custom duration. |
| Practice | Home and Presets navigation, total time, Exercises and Duration tabs. Reorder with a grip and a visible drop target. Keep the exercise icon, label, time, pencil and selection control aligned. Preparation includes the warm-up. Preparation and Closing stay at the ends. |
| Silent timer | Leave all exercise rows in place and show them as inactive. Show time and chime state in the silence row. Restore the earlier selection when switching back. |
| Duration | Center the total in the segmented ring until a boundary is selected. Changing a boundary transfers seconds between adjacent exercises. Highlight both affected rows, keep the others legible and order the legend by practice sequence. Keep the total fixed. Replace the drag hint with the minimum-duration explanation when needed. |
| Presets | Custom before Suggested, each sorted by duration. Align the time, name, optional edit pencil and final check or arrow. Suggested practices remain available. Selecting a different home duration leaves the saved preset intact. |
| Guidance | Minimal, Moderate and Detailed describe prompt frequency. Show which level is inherited when editing an exercise. Overrides apply across presets. Show minutes at this level and in total. |
| Timer | Large clock, readable progress ring, practice name, section and guidance. Keep seek, sound, pause, resume and end accessible. Confirm ending a session. Dim only when appropriate. Keep the completed session at 00:00 until dismissed. |
| Sound | Independent voice, chime, AUM and background volumes. A drag temporarily previews sound when possible. A tap only changes volume. Releasing a drag keeps an explicitly started sample playing. In Nature sounds, place preview before selection and align silence with the other choices. |
| Reminders | Large time on the left. Two compact lines in the middle show duration with practice name and seven bullet-separated weekdays. Highlight selected days. Use a full-height switch area at right. Keep the wheel time picker and the calculated notification time in the editor. |
| Settings and About | Keep Presets easy to find, use breadcrumb navigation and retain the sound credits. Keep “Silence is priceless. It costs zero bytes.” in About. |

## Interaction checks

- Keep in-app option sheets dismissible by dragging down, tapping outside and using Back. Retain the system UI for permissions.
- Keep touch targets generous. Provide labels and non-drag alternatives for accessible editing. Test the timer with touch exploration, enlarged text and screen dimming. Allow scrolling when space is genuinely short.
- Check dark and light, a compact 360-pixel viewport, and the tester's Galaxy. Inspect 15 minutes with all four exercises and a 180-minute custom session with a long preset name.
- Compare the 12 UI states with [screens.cjs](tests/screens.cjs) when preserving a release. Record intentional differences in [CHANGELOG.md](CHANGELOG.md). Device tests cover audio focus, permissions, lock screen and Android WebView behavior.
