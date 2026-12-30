# 0.13.0 · build 28

Based on main 1b045f97bee5ec69e0ceebd63b3c93f80e6a3602. As in 0.12.0, generated audio and the refreshed inventory are local build outputs. From a clean checkout with the dependencies in README.md and docs/audio/VOICES.md, run `bash tests/candidate013.sh`. Sign the resulting unsigned APK locally with `./sign.sh 0.13.0`.

The renderer uses the 0.12.0 script except for the three original short masters (tension_dissolve, neck_light, eyebrows). It adds voice-0.13.0.json and copies the first sentence of rub through the pause at five seconds for Minimal.

The listening build reused the verified 0.12.0 takes. Of 149 packaged recordings, 142 match that APK byte for byte. The 1,528 scheduling tests, 12 listening plans, settings, release tests and clock passed. Candidate plans.dat SHA-256 is 3473419e1e0b7822a6b2d7841650d7a96591e270793934c945fe1d89200093f9.

On the phone, check the pause before lowering the hands, the switch after the third body release, and the shorter light cues. Compare the silence in Minimal and the omitted column in 15-minute Moderate against Detailed. Closing and AUM timing are unchanged.
