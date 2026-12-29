# supplanter64 Homebrew Tap

Official Homebrew Cask tap for macOS applications maintained by [@supplanter64](https://github.com/supplanter64).

## Casks

### HeadRush Control

Standalone desktop app and LAN bridge for [HeadRush Control](https://github.com/supplanter64/headrush-control) (Apple Silicon `arm64` & Intel `x86_64`).

```sh
brew install --cask supplanter64/tap/headrush-control
```

Upgrade:

```sh
brew upgrade --cask supplanter64/tap/headrush-control
```

### RigBuilder

Standalone guitar multi-effects rig host ([RigBuilder](https://github.com/supplanter64/RigBuilder), Universal macOS `arm64` + `x86_64`).

```sh
brew install --cask supplanter64/tap/rigbuilder
```

Upgrade:

```sh
brew upgrade --cask supplanter64/tap/rigbuilder
```

> **macOS Gatekeeper Note**: Both casks are unsigned community builds (built without an Apple Developer Program subscription). Each cask clears the macOS Gatekeeper quarantine attribute (`xattr -cr`) automatically during installation.
