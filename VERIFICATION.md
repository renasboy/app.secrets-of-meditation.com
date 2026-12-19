# Recovery checks

## Files

| Item | SHA-256 |
| --- | --- |
| Original 0.10.1 APK | `841a9af080de340a3c6ec3efa1f07897dd7e6c37b39d7f68a303331fc0b23e8f` |
| 0.10.2 APK · build 24 | `43f46dfb086f8e5601f10954bf0019ae16a6084131c3a5d8e751814d3e6652be` |
| Shared classes.dex | `0bd118de6368b14588662d1b5603adf2204a22aab77491ec88084e1d8bbf2d5c` |
| New preview signing certificate | `319694f3edba2a4d6b8febe7237fbf79c7a79cde19c3231166f899190264a045` |
| Encrypted preview backup | `853756b7c533f0ad5dc15dd61079f294d4113b09f027835111b45b9de5341534` |

The release artifact is `app.secrets-of-meditation.com-0.10.2.apk`. Both APK signatures verified. The corrected build passed Android v2 and v3 signature verification and 4-byte alignment. No permissions were added. The preservation script fixes ZIP entry timestamps. Rebuilding with the same tool versions and signing key reproduced the signed APK byte for byte. Use the following check to compare the original 0.10.1 APK with this release.

```bash
python3 tests/check_apk.py path/to/old.apk path/to/recovery.apk
```

The check compared 147 uncompressed payloads directly. The 136 Ogg clips are stored uncompressed for Android file-descriptor playback. Six interface files, four packaged resources and the compiled program match byte for byte. The resource table changed only for the application ID. Compared with 0.10.1, the decoded manifest differs only in the package, version name and version code, excluding source-line metadata. The launcher label is **Meditation** and the application label is **Secrets of Meditation**. Compared with build 23 of 0.10.2, only the launcher label and version code changed in the manifest. The application ID and signing certificate are unchanged.

## Reconstructed code

The original DEX was translated for JVM tests with dex2jar 2.4 and ASM 9.5 stack frames. The original and reconstructed codes produced identical rows with `tests/Probe.java`, using the same Kotlin standard library. The editable project compiled to an APK, which was signed and verified separately. Its compiled DEX was also translated and checked against the same cases. No differences were found in the tested outputs.

- 498 Complete plans across all 166 integer durations from 15 through 180 minutes and three guidance levels.
- 1024 seeded combinations of section order, inclusion, scan direction, interval, AUM and guidance overrides.
- Five silent timers and one manually allocated practice.
- Compared section lengths, stages, raw and softened cue times, names, volumes and two ambient configurations.
- Additional checks covered ambient gain, envelope, volume migration, and next reminders for all 127 weekday masks near two Amsterdam clock changes. The separate clock test covers pause, resume and completion.

The local regression command checks the resulting digest from the original in `tests/check-engine.sh`. The digest covers fixed inputs and serialized results, so intentional changes need review.

## Interface

The files extracted from both APKs were rendered in headless Chromium at 360 × 780 with identical simulated native data, including an identical version label for comparison. Screenshots matched for the home page, exercise list, duration ring, presets, guidance, overrides, settings, sound, reminders, reminder editor, About and timer in each theme. Screen tests wait for layout and paint before capturing a new view. To repeat the screenshot test with Node, Playwright and its Chromium browser available, run the following.

```bash
node tests/screens.cjs path/to/old/assets/ui path/to/recovery/assets/ui
```

These checks do not test a real phone, Android WebView behavior, sound through headphones, system notification delivery, or uninterrupted screen-locked playback. Confirm those on a device before treating the reconstructed Kotlin as the new production baseline.
