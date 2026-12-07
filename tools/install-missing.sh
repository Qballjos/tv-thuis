#!/usr/bin/env bash
set -e
# macOS: installs what ./build.sh and tools/check.sh need, only what's missing.
command -v brew >/dev/null || { echo "Install Homebrew first: https://brew.sh"; exit 1; }
java -version 2>&1 | grep -qE 'version "(1[7-9]|[2-9][0-9])' || brew install --cask temurin@17
command -v adb >/dev/null || brew install --cask android-platform-tools
command -v sdkmanager >/dev/null || brew install --cask android-commandlinetools
for t in node go gh; do command -v "$t" >/dev/null || brew install "$t"; done
command -v python3 >/dev/null || brew install python
sdk="$(brew --prefix)/share/android-commandlinetools"
sdkmanager --sdk_root="$sdk" "build-tools;34.0.0" "platforms;android-34"
grep -q ANDROID_HOME ~/.zshrc 2>/dev/null || echo "export ANDROID_HOME=\"$sdk\"" >> ~/.zshrc
echo "Done. Open a new terminal."
