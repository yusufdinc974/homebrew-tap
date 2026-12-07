#!/usr/bin/env bash
# Installs the cask from this checkout the way a user would, then checks that
# the app has no quarantine flag and stays running after launch.
set -euo pipefail

tap_dir="$(brew --repository)/Library/Taps/yusufdinc974/homebrew-tap"
mkdir -p "$(dirname "$tap_dir")"
rm -rf "$tap_dir"
ln -s "$GITHUB_WORKSPACE" "$tap_dir"

brew style Casks/linguareader.rb
brew install --cask yusufdinc974/tap/linguareader

app="/Applications/LinguaReader.app"
test -d "$app"
if xattr -p com.apple.quarantine "$app" >/dev/null 2>&1; then
  echo "::error::LinguaReader.app still has the quarantine flag"
  exit 1
fi
codesign --verify --deep "$app"

open "$app"
sleep 20
if ! pgrep -x LinguaReader >/dev/null; then
  echo "::error::LinguaReader did not stay running after launch"
  exit 1
fi
echo "LinguaReader launched and is running."

brew uninstall --cask --zap yusufdinc974/tap/linguareader
test ! -d "$app"
