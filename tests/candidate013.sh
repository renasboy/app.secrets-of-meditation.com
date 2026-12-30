#!/usr/bin/env bash
# Run in a clean checkout with the Kokoro models in tools/models.
set -euo pipefail
cd "$(dirname "$0")/.."
node tests/settings.cjs
python3 tests/test_release.py -v
python3 tools/voice012.py --013
bash build-local.sh
bash tests/check-engine.sh --candidate
mkdir -p releases
cp build/local/editable-unsigned.apk releases/app.secrets-of-meditation.com-0.13.0-unsigned.apk
