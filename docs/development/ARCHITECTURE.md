# Architecture and compatibility

The Android app is Kotlin with a local WebView interface. Read [the native sources](../../app/src/main/java/com/secrets_of_meditation/app/) together with [the web interface](../../app/src/main/assets/ui/). The app has no internet permission. Keep the bridge local and navigation restricted. Use native dialogs only where the OS needs them.

| File | Change carefully |
|---|---|
| Main.kt | WebView lifecycle, settings migration, JavaScript bridge, preview ownership, notification entry points and timer updates |
| Practice.kt | Foreground media playback, audio focus, headphone disconnect, wake lock, two audio streams, progress accounting and completion |
| Clock.kt | Real elapsed versus active time. Seeking cannot earn skipped minutes. |
| Sequence.kt | Persisted recipes, duration split and minima |
| Timeline.kt | Stage boundaries, reusable voice prompts, AUM count, gains and quiet periods |
| Ambience.kt / Options.kt | Nature windows, gain curves, reminder dates, level thresholds and interval chimes |
| Storage.kt | Local preferences, custom presets, protected Suggested presets and reminder scheduling |
| app.js / s.css | Screen state, navigation, bottom sheets, touch gestures, SVG rings, accessibility and themes |

Recipe format is order, mask, direction and manual split separated by vertical bars. Default order is 2345, mask 125. IDs are 0 Preparation, 1 retired warm-up, 2 Body scan, 3 Breathing, 4 Visualization, 5 Mind scan, 6 Closing and 7 Silence. Preserve slot 1 migration. Direction values 0–3 mean up, down, both and alternate. AUM and Quiet rest display Mind scan guidance. Keep legacy stage names readable when restoring state.

Custom presets remember fixed duration, selection, sequence, manual timing and sound settings. Suggested IDs are full, short, body, mind and silent. Reminders use a preset reference and local time. Recheck changes against the native and WebView models, including old preference defaults, muted channels, notification permission and local clock transitions.
