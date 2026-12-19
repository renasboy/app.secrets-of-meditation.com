"""Render timed listening tests from complete utterances, entirely on the desktop."""
import hashlib
import json
from pathlib import Path
import wave
import numpy as np
from kokoro_onnx import Kokoro

ROOT = Path(__file__).resolve().parent
BASE = 'https://github.com/thewh1teagle/kokoro-onnx/releases/download/model-files-v1.1/'
FILES = {
    'kokoro-v1.0.onnx': 'beb0d1848dee9a49da392cc3df26958d46cfa35d321edf434f52949153f0df3a',
    'voices-v1.0.bin': 'bca610b8308e8d99f32e6fe4197e7ec01679264efed0cac9140fe9c29f1fbf7d'
}
RATE = 24000

def assets(folder):
    for filename, digest in FILES.items():
        dest = folder / filename
        if not dest.is_file():
            raise SystemExit(f'Missing {dest}. Obtain {BASE}{filename} before rendering.')
        with dest.open('rb') as f:
            if hashlib.file_digest(f, 'sha256').hexdigest() != digest:
                raise SystemExit(f'Checksum failed for {dest}. Check the model files.')
        yield str(dest)
