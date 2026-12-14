#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
if ! command -v javac >/dev/null 2>&1; then
  echo "JDK 17 or newer is required (javac not found)."
  exit 1
fi
rm -rf build
mkdir -p build
echo "Compiling DSA + GUI + Audio + Main Application..."
javac -encoding UTF-8 -d build src/dsa/*.java src/gui/*.java src/audio/*.java src/app/*.java
echo "Starting DSA Escape Room..."
java -cp build DSAEscapeRoom
