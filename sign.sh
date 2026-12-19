#!/usr/bin/env bash
# Secrets of Meditation | local Android preview signing. Run from the repo root.
# ./sign.sh VERSION [unsigned.apk [backup.tar.gz.age [SSH-private-key]]]
set -euo pipefail
umask 077
export LC_ALL=C

die() { echo "Stopped. $*" >&2; exit 1; }
usage() { echo "Usage: ./sign.sh VERSION [unsigned.apk [backup.tar.gz.age [SSH-private-key]]]"; }
if [[ ${1:-} == --help || ${1:-} == -h ]]; then usage; exit 0; fi
if [[ $# -lt 1 || $# -gt 4 || ! $1 =~ ^v?[0-9]+\.[0-9]+\.[0-9]+$ ]]; then usage >&2; exit 2; fi

version=${1#v}
name=app.secrets-of-meditation.com-$version
out=releases/$name.apk
input=${2:-releases/$name-unsigned.apk}
if [[ $# -lt 2 && ! -f $input && -f build/local/editable-unsigned.apk ]]; then
    input=build/local/editable-unsigned.apk
fi
backup=${3:-${MEDITATION_BACKUP:-}}
identity=${4:-${MEDITATION_IDENTITY:-$HOME/.ssh/id_ed25519}}
expected=319694f3edba2a4d6b8febe7237fbf79c7a79cde19c3231166f899190264a045
[[ -f $input ]] || die "Missing $input. Supply an unsigned APK or run ./build-local.sh first."
[[ ! -e $out && ! -L $out ]] || die "$out already exists. Move it aside before signing again."
[[ -f $backup ]] || die "Set MEDITATION_BACKUP to the path of .age file."
[[ -f $identity && $identity != *.pub ]] || die "Set MEDITATION_IDENTITY to the matching private SSH key path on this machine."
for tool in age tar apksigner sha256sum; do
    command -v "$tool" >/dev/null || die "Missing $tool on PATH."
done
aapt=$(command -v aapt2 || command -v aapt) || die "Install Android Build Tools with aapt2 or aapt."

echo "[1/4] Checking $input"
mkdir -p releases
work=$(mktemp -d "${XDG_RUNTIME_DIR:-${TMPDIR:-/tmp}}/meditation-sign.XXXXXXXX")
stage=
cleanup() {
    rm -rf -- "$work"
    if [[ -n $stage ]]; then rm -rf -- "$stage"; fi
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
trap 'exit 129' HUP
stage=$(mktemp -d releases/.sign.XXXXXXXX)
cp -- "$input" "$work/input.apk"
"$aapt" dump badging "$work/input.apk" > "$work/info"
grep -Fq "package: name='com.secrets_of_meditation.app.restore'" "$work/info" || die "Wrong application ID."
grep '^package:' "$work/info" | grep -F "versionName='$version'" >/dev/null || die "The APK version does not match $version."
if apksigner verify "$work/input.apk" >/dev/null 2>&1; then
    die "The input already has a valid signature. Supply the unsigned build."
fi

echo "[2/4] Opening the encrypted backup locally"
age -d -i "$identity" "$backup" | tar -xz -C "$work" --no-same-owner -- preview.p12 password
for file in preview.p12 password; do
    [[ -s $work/$file && ! -L $work/$file ]] || die "Invalid backup."
done

echo "[3/4] Signing with the Android preview key"
apksigner sign --ks "$work/preview.p12" --ks-key-alias recovery \
    --ks-pass "file:$work/password" --v4-signing-enabled false \
    --out "$stage/signed.apk" "$work/input.apk"
rm -f -- "$work/preview.p12" "$work/password"

echo "[4/4] Verifying the signature and matching it to 0.11.1"
apksigner verify --verbose --print-certs "$stage/signed.apk" > "$work/report"
grep -Fxq "Signer #1 certificate SHA-256 digest: $expected" "$work/report" ||
    die "Different signing certificate. No APK was installed in releases/."
grep -Fxq "Number of signers: 1" "$work/report" || die "Unexpected number of signers."
ln -T -- "$stage/signed.apk" "$out"
echo "Verified $out"
(cd releases && sha256sum "$name.apk")
echo "No files were committed or uploaded."
