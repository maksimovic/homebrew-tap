# Homebrew tap

```sh
brew tap maksimovic/tap
brew trust maksimovic/tap
brew install --cask charge-watch
```

`brew trust` is needed once: Homebrew refuses casks from taps it does not know.

Casks:

- [charge-watch](https://github.com/maksimovic/charge-watch): menu bar app that warns when a Mac is plugged in but not really charging. Not signed with an Apple Developer ID, so macOS blocks its first open: click **Open Anyway** under System Settings → Privacy & Security, or run `xattr -d com.apple.quarantine "/Applications/Charge Watch.app"`.
