#!/usr/bin/env bash
# Installs what ./build.sh and tools/check.sh need on macOS, only what's missing:
# JDK 17+, adb, Android command-line tools, build-tools 34.0.0, android-34, node, go, python3.
set -e
cd "$(dirname "$0")/.."
command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh"; exit 1; }

java -version 2>&1 | grep -qE 'version "(1[7-9]|[2-9][0-9])' || brew install --cask temurin@17
command -v adb >/dev/null || brew install --cask android-platform-tools
[ -d "$(brew --prefix)/share/android-commandlinetools" ] || brew install --cask android-commandlinetools

export ANDROID_HOME="${ANDROID_HOME:-$(brew --prefix)/share/android-commandlinetools}"
SDKM="$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager"
yes | "$SDKM" --licenses >/dev/null || true
"$SDKM" "build-tools;34.0.0" "platforms;android-34"

command -v node >/dev/null || brew install node
command -v go >/dev/null || brew install go   # workflow lint (actionlint)
command -v python3 >/dev/null || brew install python

grep -q 'ANDROID_HOME' ~/.zshrc 2>/dev/null || echo "export ANDROID_HOME=\"$ANDROID_HOME\"" >> ~/.zshrc
echo "Done. Open a new terminal, then run tools/check.sh."
