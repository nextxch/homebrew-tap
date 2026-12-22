# nextxch Homebrew Tap - Official macOS Casks

[![Audit Casks](https://img.shields.io/github/actions/workflow/status/nextxch/homebrew-tap/ci.yml?branch=main&style=flat-square&label=Audit%20Casks)](https://github.com/nextxch/homebrew-tap/actions/workflows/ci.yml)
[![nextxch Desktop](https://img.shields.io/badge/nextxch%20Desktop-v1.8.4-059669?style=flat-square)](https://nextxch.com/desktop/)
[![macOS](https://img.shields.io/badge/macOS-Apple%20Silicon%20%26%20Intel-111827?style=flat-square)](https://nextxch.com/desktop/)
[![Apple Notarized](https://img.shields.io/badge/Apple-Developer%20ID%20%26%20Notarized-2563EB?style=flat-square)](https://nextxch.com/trust/)
[![Made in Germany](https://img.shields.io/badge/Engineered%20in-Germany%20(EU)-1E293B?style=flat-square)](https://nextxch.com/compliance/)

Official [Homebrew](https://brew.sh/) tap for **nextxch** desktop packages on macOS, maintained by [iqmeta GmbH](https://nextxch.com/).

- **Product Page:** [nextxch.com/desktop/](https://nextxch.com/desktop/) ([Deutsch](https://nextxch.com/de/desktop/))
- **Documentation:** [nextxch.com/docs/](https://nextxch.com/docs/) · **Trust Center & Changelog:** [nextxch.com/trust/](https://nextxch.com/trust/)
- **Server Deployment Hub:** [`nextxch/server`](https://github.com/nextxch/server) (Docker, Helm, Kubernetes, GitOps, Cosign)
- **Open-Source Standalone Webmail:** [`nextxch/nextxch-litewebmail`](https://github.com/nextxch/nextxch-litewebmail) (AGPLv3)

---

## Quick Install

Install **nextxch Desktop** on Apple Silicon (`arm64`) or Intel (`x86_64`, macOS 11 Big Sur or newer):

```bash
brew tap nextxch/tap && brew install --cask nextxch/tap/nextxch-desktop
```

Or run both commands separately:

```bash
brew tap nextxch/tap
brew install --cask nextxch/tap/nextxch-desktop
```

## Available Casks

| Cask Token | Application | Latest Version | Architectures | Signing & Notarization |
| :--- | :--- | :--- | :--- | :--- |
| `nextxch-desktop` | [nextxch Desktop](Casks/nextxch-desktop.rb) | `1.8.4` | Apple Silicon (`arm64`), Intel (`x86_64`) | Apple Developer ID (`iqmeta GmbH`), notarized & stapled |

---

## Why nextxch Desktop?

- **Fast Native Client (Rust + Tauri 2):** Lightweight, ad-free, and free to use with **nextxch Server** as well as any standard IMAP/SMTP/CalDAV/CardDAV mail provider.
- **Offline-First & Local Search:** Full local SQLite WAL cache with sub-millisecond FTS5 full-text search across emails, attachments, contacts, and calendar events.
- **Zero-Trust & Local Vault:** Optional local encryption using Argon2id + AES-256-GCM, OpenPGP and S/MIME support, and built-in SPF/DKIM/DMARC/ARC security diagnostics.
- **Business & EU Compliance Ready:** Native ZUGFeRD 2.2 / XRechnung e-invoice preview, multi-window compose and reader, Edit as New (resend), unified inbox, and local PST/MBOX/EML import and export.
- **Verified In-App Auto-Updates:** Signed `latest.json` update manifest verified with Ed25519 alongside Homebrew upgrades.

---

## Upgrade, Livecheck & Uninstall

### Upgrade via Homebrew

```bash
brew update
brew upgrade --cask nextxch-desktop
```

### Check Latest Upstream Version

```bash
brew livecheck --cask nextxch/tap/nextxch-desktop
```

### Uninstall

Remove only the application bundle (keeps local mail database and settings):

```bash
brew uninstall --cask nextxch-desktop
```

Remove the application plus local caches, preferences, and saved state:

```bash
brew uninstall --zap --cask nextxch-desktop
```

---

## Security & Integrity Verification

Every release in this tap is continuously audited on macOS via GitHub Actions (`brew style`, `brew audit --cask --strict --online`, and `brew livecheck`).

- **Checksums:** Published at [nextxch.com/downloads/desktop/SHA256SUMS.txt](https://nextxch.com/downloads/desktop/SHA256SUMS.txt) and Ed25519-signed [latest.json](https://nextxch.com/downloads/desktop/latest.json) ([signature](https://nextxch.com/downloads/desktop/latest.json.sig)).
- **Verify Apple Notarization & Signature locally after install:**

```bash
spctl -a -vv "/Applications/nextxch Desktop.app"
codesign -dv --verbose=4 "/Applications/nextxch Desktop.app"
```

---

## Schnellstart (Deutsch)

**nextxch Desktop** ist der native, offline-faehige E-Mail-, Kalender-, Kontakte- und Groupware-Client von iqmeta GmbH (kostenlos und werbefrei fuer nextxch Server sowie beliebige IMAP-/SMTP-/CalDAV-/CardDAV-Postfaecher):

```bash
brew tap nextxch/tap && brew install --cask nextxch/tap/nextxch-desktop
```

Alle macOS-Pakete (Apple Silicon und Intel) sind mit Apple Developer ID (`iqmeta GmbH`) signiert und von Apple notarisiert. Weitere Infos und Downloads fuer Windows, macOS und Raspberry Pi 5 finden Sie unter [nextxch.com/de/desktop/](https://nextxch.com/de/desktop/).

---

## License

The Homebrew cask definitions in this repository are licensed under the [MIT License](LICENSE).
The distributed **nextxch Desktop** binaries are proprietary software licensed under the [nextxch EULA](https://nextxch.com/legal/eula/).
