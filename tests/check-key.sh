#!/usr/bin/env bash
# Run locally with age and a JDK. Never send an SSH private key or the decrypted files.
set -euo pipefail
umask 077
file=${1:-../Meditation-Preview-Key.tar.gz.age}
identity=${2:-"$HOME/.ssh/id_ed25519"}
dest=${XDG_RUNTIME_DIR:-}
if [[ ! -d "$dest" ]]; then dest=${TMPDIR:-/tmp}; fi
work=$(mktemp -d "$dest/meditation-verify.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
age -d -i "$identity" "$file" | tar -xz -C "$work" --no-same-owner -- preview.p12 password
digest=$(keytool -exportcert -alias recovery -keystore "$work/preview.p12" \
    -storepass:file "$work/password" | sha256sum | cut -d' ' -f1)
if [[ "$digest" != 319694f3edba2a4d6b8febe7237fbf79c7a79cde19c3231166f899190264a045 ]]; then
    echo "Unexpected signing certificate." >&2
    exit 1
fi
echo "Backup opened. Signing certificate matches Meditation 0.10.2."
