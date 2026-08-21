# dev-tools-desktop (Homebrew tap)

Homebrew tap + release host for [Dev Tools](https://github.com/Vihat-Software/dev-tools-desktop), [Vihat Software](https://vihatsoftware.com)'s
menu-bar desktop tray app (see the main `dev-tools-extension` repo's `DESKTOP.md`
for how the app itself is built).

## Install

```bash
brew tap Vihat-Software/dev-tools-desktop https://github.com/Vihat-Software/dev-tools-desktop
brew install --cask vhs-dev-tools-desktop
```

> This repo isn't named `homebrew-<something>`, so the short form
> `brew tap Vihat-Software/dev-tools-desktop` alone won't resolve — pass the
> full URL as shown above (or rename this repo to `homebrew-dev-tools-desktop`
> later to enable the short form).

**Not signed/notarized yet.** First launch will trigger Gatekeeper's
"cannot be opened because the developer cannot be verified" warning. Either
right-click the app in Finder → Open once, or run:

```bash
xattr -cr "/Applications/Dev Tools.app"
```

## Cutting a new release

Fully automated from the `dev-tools-extension` repo (source code for the app itself
lives there and is never pushed here — this repo only ever receives the built
`.zip` as a GitHub release asset, plus the one-line cask bump):

```bash
bash release-desktop.sh --brew
```

Requires the `gh` CLI, authenticated (`brew install gh && gh auth login`), and a
local clone of this repo — defaults to `../dev-tools-desktop` next to
`dev-tools-extension`, cloned automatically on first run if missing (override
with `TAP_REPO_PATH`). It builds the app, zips it, creates/updates the GitHub
release tagged `v<version>` with that zip attached, then bumps `version`/`sha256`
in `Casks/vhs-dev-tools-desktop.rb` here and pushes.

To sanity-check the formula manually after a run:

```bash
brew audit --cask Casks/vhs-dev-tools-desktop.rb
brew style --cask Casks/vhs-dev-tools-desktop.rb
brew install --cask ./Casks/vhs-dev-tools-desktop.rb
```

## License

MIT — see `LICENSE`.
