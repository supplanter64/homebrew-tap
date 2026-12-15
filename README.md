# RigFoundry Homebrew Tap

Official Homebrew Cask tap for [RigFoundry](https://github.com/supplanter64/RigFoundry) (Universal macOS `arm64` + `x86_64`).

## Install

```sh
brew install --cask supplanter64/tap/rigfoundry
```

The cask downloads the Universal DMG from GitHub Releases and clears macOS Gatekeeper quarantine (`xattr -cr`) automatically after installation.

## Upgrade

```sh
brew upgrade --cask supplanter64/tap/rigfoundry
```
