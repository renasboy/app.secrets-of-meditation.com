#!/usr/bin/env bash
# Run against the local Kotlin build. No Android emulator needed.
set -euo pipefail
cd "$(dirname "$0")/.."
stdlib="${KOTLIN_STDLIB:-$(dirname "$(readlink -f "$(command -v kotlinc)")")/../lib/kotlin-stdlib.jar}"
src=build/local/app.jar
test -f "$src" || { echo "Run ./build-local.sh first." >&2; exit 1; }
out=build/checks
mkdir -p "$out"
java -m jdk.compiler/com.sun.tools.javac.Main -source 17 -target 17 -Xlint:-options \
    -cp "$stdlib:$src" -d "$out" tests/Probe.java
java -cp "$out:$stdlib:$src" Probe > "$out/plans.dat"
echo "1bc781815bf9135b32c76b0f7be83f9b9580d162a8d869b85c8b8d4be80b5c5d  $out/plans.dat" | sha256sum --check
echo "1528 plans, ambient levels and reminder calculations match 0.10.1."
kotlinc -cp "$src" tests/ClockTest.kt -d "$out/clock.jar"
java -cp "$out/clock.jar:$stdlib:$src" ClockTestKt
