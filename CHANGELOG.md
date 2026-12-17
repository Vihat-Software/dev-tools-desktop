# Desktop App Changelog

All notable changes to the Tauri desktop app (macOS) will be documented in this file, separate from the browser extension's `CHANGELOG-browser.md`.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.4.1]

### Added

- 2FA codes: each key shows its platform's logo (Google, GitHub, Microsoft, Amazon, AWS, Apple, Facebook, X, Discord, Dropbox, Cloudflare, GitLab) beside its code, with a letter fallback for other names.
- 2FA codes: the Add key dialog suggests common platforms — tap one to fill in the key name.

## [1.4.0]

### Added

- 2FA codes: a new header dialog that keeps your authenticator keys and shows their live one-time codes (click to copy).
- Add keys by dropping or choosing a QR image from an authenticator export, or by typing a key or `otpauth://` link.
- Optional PIN lock that encrypts the saved keys, with a shuffled number pad that unlocks as soon as the PIN length is entered.
- Edit mode to drag keys into order or remove them, and a share mode that turns selected keys into a QR code you can copy or download.
- Pasting an `otpauth-migration://` link into the popup input opens the 2FA dialog and saves its keys.
- Keys are stored on this device.

## [1.3.3]

### Changed

- Every detected-input preview (JWT, URL, date, color, cURL, SVG, Base64, UUID, etc.) now uses one consistent card layout with icon-only Copy / Open / Download actions.
- Input history rows now have a Copy button.
- Epoch-timestamp hints in decoded JSON and JWT now only appear for 10-digit (seconds) or 13-digit (milliseconds) values.

## [1.3.2]

### Changed

- Settings now stays open when the window hides and reopens with the tray icon (within 10 minutes), including after restarting the app.

## [1.3.1]

### Changed

- Icons now use one consistent icon set, with consistent sizes in the header menus.

## [1.3.0]

### Added

- Input history: a new button in the header (next to About and Settings) lists every input the auto-parser detected. Click an entry to reuse it, remove one, or Clear all (with confirmation).

### Fixed

- Settings panel no longer shows a tiny scrollbar.

## [1.2.0]

### Added

- Pasted text containing invisible characters (zero-width spaces, no-break spaces, BOM, bidi marks) now shows an "Invisible" view with Copy cleaned / Replace input; when the text is also another type (date, URL, ...) chips switch between the two previews.
- Quick actions in the empty preview: `Date.now()`, UUID v4/v7 and a random color.

### Changed

- The preview area is now borderless and the "?" samples button sits under Paste, leaving more room for previews.
- About panel: updated the auto-detect list (UUID, SIP, PBX event headers, magnet link, invisible characters) and added links to the VS Code extension on the Marketplace and Open VSX.

## [1.1.4]

### Changed

- Date preview now shows the Local and UTC times as `hh:mm:ss dd/mm/yyyy`, with the timezone (e.g. `UTC+7`) after the Local value.

### Fixed

- Epoch timestamp hints in decoded JSON (e.g. JWT claims) now show your local time with its timezone instead of a UTC ISO string.

## [1.1.3]

### Fixed

- FreeSWITCH-style VOIP dial strings using square-bracket `[var=val,...]` variable blocks (e.g. ring-group/enterprise-strategy legs), or both a `{}` and `[]` block together, are now recognized by the VOIP auto-detector

### Changed

- The VOIP auto-detect preview for FreeSWITCH dial strings now shows global variables and leg-only variables as separate sections instead of merging them together

## [1.1.2]

### Fixed

- Popup's date auto-detect now recognizes Unix timestamps from any year, not just roughly 2001-2100 (pre-2001 timestamps were previously missed)

## [1.1.1]

### Added

- Popup now recognizes pasted "event headers" dumps — FreeSWITCH's plain event format (e.g. a `CHANNEL_DATA` event) and Asterisk's Manager Interface (AMI) events — showing every header as JSON, ready to open in the code viewer

### Fixed

- Pasted text that merely contains an embedded `<svg>...</svg>` snippet — like a JS/HTML file's inline icon component — is no longer mistakenly detected as a raw SVG image

## [1.1.0]

### Added

- Popup now recognizes pasted SIP (Session Initiation Protocol) messages — call requests and responses like INVITE, 100 Trying, and 183 Session Progress — showing their headers (Via, From, To, Call-ID, CSeq, Contact, User-Agent, etc.) plus the embedded SDP session/media details when a body is present

### Changed

- JWT, cookie, URL, TLV, VOIP dial string, Flatted, and SDP previews now show their data as a collapsible, syntax-colored JSON tree instead of a flat list, so nested details (SDP media codecs/candidates, TLV nested fields, etc.) are fully readable and can be expanded/collapsed
- A cookie value that's itself JSON (or URL-encoded JSON) now expands inline in its preview instead of needing a separate "Open as JSON" button
- Popup opens faster: its paste-and-detect preview area now loads on demand instead of upfront

### Fixed

- Long values (e.g. UUIDs, long URLs) in a detected preview no longer force the preview panel to scroll sideways
- SDP preview no longer mislabels its session id/version numbers as a date/timestamp
- Nested object/array braces in a JSON tree preview now line up in a straight column instead of rendering slightly crooked
- Popup no longer jumps to the wrong vertical position after its height changes (e.g. when a detected value's preview grows or shrinks the popup)

## [1.0.8]

### Fixed

- Popup now actually stays visible on top when another app is fullscreen, replacing the previous release's attempt at this — which didn't work, and could also make the popup open in the wrong position on some multi-monitor setups

## [1.0.7]

### Fixed

- Popup's base64 auto-detect now recognizes base64 text with its trailing `=` padding stripped off, instead of only matching fully-padded base64

## [1.0.6]

### Fixed

- Popup no longer disappears when opened while another app is in fullscreen — it now shows up on top instead of being hidden behind the fullscreened app

## [1.0.5]

### Added

- New "Open Logs Folder" button in Settings, for grabbing the app's debug log when reporting a bug
- New "About" (ⓘ) menu in the header: an intro to the popup's auto-detect features, app info (company, homepage, author, version, release date), and links to the full-featured browser extension (Chrome/Edge/Firefox)

### Fixed

- Popup now lands on the correct external monitor and position on more multi-monitor setups, including touch-capable displays
- Fixed the app becoming unresponsive to the tray icon (requiring a full quit and reopen) after clicking the icon on a different monitor shortly after opening the popup
- Fixed the app becoming unresponsive after switching macOS display modes (e.g. mirroring vs. separate displays) while the popup was open
- Dev builds (`yarn desktop:dev`) now show the full-color tray icon by default instead of the monochrome one, so a dev build is easy to tell apart from an installed release

## [1.0.4]

### Fixed

- Popup now opens in the right place on the first click when using multiple monitors, instead of landing on the wrong display or in the wrong spot

## [1.0.3]

### Added

- Popup now has a translucent background with rounded corners, instead of a plain opaque rectangle

### Fixed

- Popup no longer opens flush against the tray icon — there's a small gap now
- Popup's rounded corners are no longer cut off by a square window edge
- Settings panel's header and close button now match the size of the main popup's header

## [1.0.2]

### Added

- New "Launch at Login" setting: starts the app automatically when you log in

### Changed

- Tray menu's "Quit" item now shows the app's name (e.g. "Quit Dev Tools")

### Fixed

- Settings panel no longer stays open the next time you open the popup after clicking away to close it

## [1.0.1]

### Added

- Popup header is back, with a Settings menu to change the theme palette and toggle the tray icon between monochrome and full-color

### Changed

- Tray icon is now a monochrome glyph that matches the color of every other menu bar icon, instead of the app's full-color gradient icon
- Hovering the tray icon now shows a "Dev Tools" tooltip
- Settings dialog now fills the whole popup window instead of a small centered box, so the theme picker's dropdown has room to open

### Fixed

- Changing the theme in Settings now actually applies it to the popup, instead of only saving the choice

## [1.0.0]

### Added

- Initial macOS desktop app: a menu bar tray icon opens/closes a popup window with the same paste-and-detect auto-parser as the browser extension (JWT, date, URL, color, cron, regex, Base64, cURL, and more)
- Popup window automatically resizes its height to fit the current content, growing and shrinking as you type or clear input, up to a max height before scrolling
