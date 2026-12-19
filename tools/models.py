"""Render timed listening tests from complete utterances, entirely on the desktop."""
import argparse
import hashlib
import json
from pathlib import Path
import urllib.request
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

def assets(folder, offline=False):
    folder.mkdir(parents=True, exist_ok=True)
    for filename, digest in FILES.items():
        dest = folder / filename
        if not dest.exists() and offline:
            raise SystemExit(f'Missing {dest}. Run once without --offline.')
        source = dest
        if not dest.exists():
            print('Downloading', filename, flush=True)
            source = dest.with_suffix('.part')
            urllib.request.urlretrieve(BASE + filename, source)
        with source.open('rb') as f:
            if hashlib.file_digest(f, 'sha256').hexdigest() != digest:
                raise SystemExit(f'Checksum failed for {source}. Check the model files.')
        if source != dest:
            source.replace(dest)
        yield str(dest)
