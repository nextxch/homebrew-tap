# Security Policy

## Supported Versions

This Homebrew tap tracks the latest stable release of **nextxch Desktop** (`1.2.x`, currently `1.2.23`).

## Reporting a Vulnerability

**Please do not report security vulnerabilities through public GitHub issues.**

Report security issues privately to **iqmeta GmbH**:

- **Email:** `security@nextxch.com` (fallback: `support@nextxch.com`)
- **RFC 9116 Policy:** `https://nextxch.com/.well-known/security.txt`
- **Disclosure Policy:** `https://nextxch.com/legal/vulnerability-disclosure/`

## Artifact Verification

- **macOS DMG Signing:** Apple Developer ID Application certificate (`iqmeta GmbH`), notarized by Apple with stapled ticket.
- **Checksums & Manifest:** `https://nextxch.com/downloads/desktop/SHA256SUMS.txt`, `https://nextxch.com/downloads/desktop/latest.json`, and Ed25519 detached signature `https://nextxch.com/downloads/desktop/latest.json.sig`.
- **Automated Auditing:** Every commit to `main` is verified on macOS via GitHub Actions (`brew style`, `brew audit --cask --strict --online`, and `brew livecheck`).
