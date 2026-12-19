#!/bin/sh
# Usage: ./release.sh 0.11.0 [--dry-run]
set -eu
cd "$(dirname "$0")"
exec python3 -u tools/release.py "$@"
