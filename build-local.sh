#!/usr/bin/env bash
# Build the recovered *editable* sources without a Gradle daemon or Android Studio.
set -euo pipefail
cd "$(dirname "$0")"
: "${ANDROID_JAR:?Set ANDROID_JAR to the platform android-35/android.jar}"
stdlib="${KOTLIN_STDLIB:-$(dirname "$(readlink -f "$(command -v kotlinc)")")/../lib/kotlin-stdlib.jar}"
test -f "$stdlib" || { echo "Set KOTLIN_STDLIB to kotlin-stdlib.jar" >&2; exit 1; }
python3 tools/voice012.py --013 --check
src=app/src/main
out=build/local
mkdir -p "$out"
tmp=$(mktemp -d "$out/temp.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
mkdir "$tmp"/{classes,gen,dex}
sed 's/<manifest /<manifest package="com.secrets_of_meditation.app.restore" /' "$src/AndroidManifest.xml" > "$tmp/AndroidManifest.xml"
aapt2 compile --dir "$src/res" -o "$tmp/res.zip"
aapt2 link -I "$ANDROID_JAR" --manifest "$tmp/AndroidManifest.xml" \
    --min-sdk-version 26 --target-sdk-version 35 --version-code 28 --version-name 0.13.0 \
    --java "$tmp/gen" --custom-package com.secrets_of_meditation.app \
    -o "$tmp/package.apk" "$tmp/res.zip"
java -m jdk.compiler/com.sun.tools.javac.Main -source 17 -target 17 -Xlint:-options \
    -d "$tmp/classes" "$tmp/gen/com/secrets_of_meditation/app/R.java"
kotlinc -jvm-target 17 -cp "$ANDROID_JAR:$tmp/classes" "$src/java" -d "$tmp/app.jar"
dexer=(d8)
if [[ -n "${R8_JAR:-}" ]]; then dexer=(java -cp "$R8_JAR" com.android.tools.r8.D8); fi
"${dexer[@]}" --min-api 26 --lib "$ANDROID_JAR" --output "$tmp/dex" "$tmp/app.jar" "$stdlib" \
    "$tmp/classes/com/secrets_of_meditation/app/"*.class
python3 - "$tmp" "$src" <<'PY'
from pathlib import Path
from zipfile import ZipFile, ZipInfo, ZIP_STORED, ZIP_DEFLATED
import sys
tmp,src=map(Path,sys.argv[1:])
with ZipFile(tmp/'package.apk','a') as z:
    for f in sorted((src/'assets').rglob('*')):
        if f.is_file():
            z.writestr(ZipInfo(f.relative_to(src).as_posix()),f.read_bytes(),ZIP_STORED if f.suffix=='.ogg' else ZIP_DEFLATED)
    for f in sorted((tmp/'dex').glob('classes*.dex')):
        z.writestr(ZipInfo(f.name),f.read_bytes(),ZIP_DEFLATED)
PY
zipalign -f 4 "$tmp/package.apk" "$out/editable-unsigned.apk"
zipalign -c 4 "$out/editable-unsigned.apk"
cp "$tmp/app.jar" "$out/app.jar"
echo "Built $out/editable-unsigned.apk from Kotlin"
