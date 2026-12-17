# Dev Tools — Desktop App

A macOS menu-bar / tray app: paste anything into the popup and get an instant preview, without a browser tab open. Everything runs locally. Desktop companion to the [Dev Tools browser extension](https://github.com/Vihat-Software/dev-tools-browser). Also the Homebrew tap and release host for the app.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/intro-desktop-dark.png">
  <img src="images/intro-desktop-light.png" alt="Dev Tools desktop tray app" width="720">
</picture>

## Install

```bash
brew tap Vihat-Software/dev-tools-desktop https://github.com/Vihat-Software/dev-tools-desktop
brew install --cask vhs-dev-tools-desktop
```

> This repo isn't named `homebrew-<something>`, so the short form `brew tap Vihat-Software/dev-tools-desktop` alone won't resolve — pass the full URL as shown above.

**Not signed/notarized yet.** First launch will trigger Gatekeeper's "cannot be opened because the developer cannot be verified" warning. Either right-click the app in Finder → Open once, or run:

```bash
xattr -cr "/Applications/Dev Tools.app"
```

## Features

- **Popup auto-detect** — paste a JWT, date/epoch, CSS color or gradient, URL, cron expression, regex, Base64, URI-encoded string, data URI, SVG, Basic Auth header, cookie string, Flatted JSON, TLV (EMVCo/VietQR), VOIP dial string / SIP message / SDP, PBX event headers, UUID, magnet link, cURL command, or text with invisible characters, and get a dedicated preview.
- **2FA codes** — save authenticator keys (QR import/share, optional PIN lock) and see live one-time codes; click to copy. Pasting an `otpauth-migration://` link saves its keys.
- **Quick actions** — `Date.now()`, UUID v4/v7, random color.
- **Lives in the tray** — click the icon for a borderless popup anchored right there; no dock icon or window chrome.
- **Settings** — theme, monochrome/color tray icon, launch at login.

Not included in the desktop build (browser-only, see the extension): raw-file viewers, standalone tools, right-click context menu, Saved/Shared Files, tech-stack scanning, 60+ color themes.

## Screenshots

| JWT                                                                             | Date                                                                              | Regex                                                                               |
| ------------------------------------------------------------------------------- | --------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------- |
| <img src="screenshots/desktop/dark/002-popup-jwt.png" width="240" alt="JWT decode"> | <img src="screenshots/desktop/dark/009-popup-detect-date.png" width="240" alt="Date"> | <img src="screenshots/desktop/dark/011-popup-detect-regex.png" width="240" alt="Regex"> |

## Releases & changelog

See [CHANGELOG.md](CHANGELOG.md). The app's source lives in a private repo; this repo only receives built `.zip` release assets, the Homebrew cask, and these docs.

## License

MIT — see `LICENSE`.
