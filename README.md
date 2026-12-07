# Homebrew tap for LinguaReader

[LinguaReader](https://github.com/yusufdinc974/LinguaReader) reads books, PDFs, manga and scans in the language you are learning: translate words, save them and review them with spaced repetition.

## Install (macOS, Apple Silicon)

```sh
brew install --cask yusufdinc974/tap/linguareader
```

Update with `brew upgrade`. Uninstall with `brew uninstall --cask linguareader` (add `--zap` to also delete your saved words and settings).

Homebrew 6 asks you to trust casks from taps outside Homebrew. Installing with the full name above trusts this one cask. To install with the short name (`brew install --cask linguareader`), run `brew trust --cask yusufdinc974/tap/linguareader` once.

## About the quarantine step

LinguaReader is ad-hoc signed but not notarized by Apple yet, so macOS blocks it when it carries the download quarantine flag. The cask's `postflight_steps` runs one command, `xattr -dr com.apple.quarantine` on `LinguaReader.app`, so it opens normally. You can read it in [`Casks/linguareader.rb`](Casks/linguareader.rb) before installing.

## How it stays up to date

A workflow here checks for a new LinguaReader release every 3 hours, updates the cask's version and checksum, installs it on a macOS runner to check that it opens, and commits it.
