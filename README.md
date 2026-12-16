# Homebrew tap

```sh
brew tap maksimovic/tap
brew trust maksimovic/tap
brew install --cask --no-quarantine charge-watch
```

`brew trust` is needed once: Homebrew refuses casks from taps it does not know.

Casks:

- [charge-watch](https://github.com/maksimovic/charge-watch): menu bar app that warns when a Mac is plugged in but not really charging. Unsigned, so `--no-quarantine` skips the Gatekeeper block.
