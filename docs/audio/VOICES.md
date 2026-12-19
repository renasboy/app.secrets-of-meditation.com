# The voice

The chosen listening test was bella30-nicole70-0.78. Blend the Kokoro voice style vectors for af_bella (0.30) and af_nicole (0.70) before synthesis. Use US English, speed 0.78, mono 24 kHz. Bella at 0.75 was engaging but could startle after quiet. Nicole at 0.80 was soft. Heart sounded energetic and Emma mechanical to the owner.

Use natural clauses and whole utterances. Keep purposeful pauses between thoughts. Do not construct speech from individual words. Body labels are standalone prompts so either direction works. If a cue sounds awkward, listen to the actual clip in context, revise the sentence and audition it first. The revised rise clip begins “As you breathe in” and runs about 8.32 seconds. Listen at 27:15 elapsed in Complete, 60 min, Detailed.

## Reproducing a take

1. Read [the inventory](inventory.csv) for duration, SHA-256 and text source. [Current text](voice-text.json) combines historical scripts, newer JSON files and 48 listening transcriptions. Treat legacy wording and punctuation as approximate until compared with the master. Some files remain for historical reasons. Never bulk-regenerate on the strength of the text alone.
2. On Linux use Python 3.11+, libseccomp and [the pinned package](../../tools/requirements.txt). Obtain Kokoro v1.0 ONNX and the v1.0 voices binary separately. [models.py](../../tools/models.py) gives the download base and SHA-256 values. Models and WAV intermediates stay outside Git. The hardened renderer denies sockets and disables runtime telemetry before loading the model. Preserve this isolation.
3. Put only changed IDs in a new JSON object mapping safe clip names to strings. Use [the rise take](../../notes/voice-0.11.1.json) as the example. From the repository root run `python3 tools/generate.py tools/models notes/voice-0.11.1.json`. Existing WAVs in tools/clips are skipped. Move any stale take aside before repeating.
4. The generator targets −22 dB active RMS, caps peaks at 0.85 and applies 360-sample ramps. Audition both on headphones and phone speakers. Encode a new take outside the app first.

```bash
ffmpeg -i tools/clips/rise.wav -ac 1 -ar 24000 -c:a libopus -application voip -b:a 32k -vbr on -map_metadata -1 build/rise.ogg
```

5. Compare volume and duration against the original. Replace only the approved asset. Recheck all applicable timelines, keep the exact new text and refresh snapshots deliberately. The historic generator catalogue alone does not recreate the app.
