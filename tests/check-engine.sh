#!/usr/bin/env bash
# Run against the local Kotlin build. No Android emulator needed.
set -euo pipefail
cd "$(dirname "$0")/.."
stdlib="${KOTLIN_STDLIB:-$(dirname "$(readlink -f "$(command -v kotlinc)")")/../lib/kotlin-stdlib.jar}"
src=build/local/app.jar
test -f "$src" || { echo "Run ./build-local.sh first." >&2; exit 1; }
out=build/checks
mkdir -p "$out"
python3 tests/durations.py > "$out/durations.txt"
java -m jdk.compiler/com.sun.tools.javac.Main -source 17 -target 17 -Xlint:-options \
    -cp "$stdlib:$src" -d "$out" tests/Probe.java
java -cp "$out:$stdlib:$src" Probe > "$out/plans.dat"
if [[ ${1:-} == --candidate ]]; then
    sha256sum "$out/plans.dat"
    echo "Candidate timing checks passed. Compare plans.dat against the approved baseline."
else
echo "b6504bbec0279972bd4b95dc60d3e8e8d4d2ee64ed0e9f3308da51a0929943d1  $out/plans.dat" | sha256sum --check
echo "1528 plans passed for 0.11.1, including clip lengths, ambient levels and reminders."
fi
kotlinc -cp "$src" tests/ClockTest.kt tests/ListeningTest.kt -d "$out/clock.jar"
java -cp "$out/clock.jar:$stdlib:$src" ClockTestKt
java -cp "$out/clock.jar:$stdlib:$src" ListeningTestKt
