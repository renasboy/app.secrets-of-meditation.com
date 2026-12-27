#!/usr/bin/env bash
# Start from an isolated checkout of main at c13d5de with the patch applied.
set -euo pipefail
cd "$(dirname "$0")/.."
node tests/settings.cjs
python3 tests/test_release.py -v
python3 tools/voice012.py
bash build-local.sh
bash tests/check-engine.sh --candidate
mkdir -p releases
cp build/local/editable-unsigned.apk releases/app.secrets-of-meditation.com-0.12.0-unsigned.apk
