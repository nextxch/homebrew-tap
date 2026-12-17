# homebrew-tap

Official Homebrew tap for **nextxch** desktop packages on macOS (Apple Silicon and Intel).

## Install nextxch Desktop

```bash
brew install --cask nextxch/tap/nextxch-desktop
```

Or add the tap first and install:

```bash
brew tap nextxch/tap
brew install --cask nextxch-desktop
```

## Upgrade

```bash
brew upgrade --cask nextxch-desktop
```

## Uninstall

```bash
brew uninstall --cask nextxch-desktop
```

To also remove local caches and preferences:

```bash
brew uninstall --zap --cask nextxch-desktop
```

## Security & Verification

- All macOS `.dmg` packages are signed with an Apple Developer ID certificate (`iqmeta GmbH`), notarized by Apple, and stapled.
- SHA-256 checksums are verified against [https://nextxch.com/downloads/desktop/SHA256SUMS.txt](https://nextxch.com/downloads/desktop/SHA256SUMS.txt) and Ed25519-signed [latest.json](https://nextxch.com/downloads/desktop/latest.json).
- Requires macOS 11 (Big Sur) or newer on Apple Silicon (`arm64`) or Intel (`x86_64`).

## Links

- Product page: [https://nextxch.com/desktop/](https://nextxch.com/desktop/)
- Documentation: [https://nextxch.com/docs/](https://nextxch.com/docs/)
- Server deployment repository: [https://github.com/nextxch/server](https://github.com/nextxch/server)
- Security & Trust Center: [https://nextxch.com/trust/](https://nextxch.com/trust/)
