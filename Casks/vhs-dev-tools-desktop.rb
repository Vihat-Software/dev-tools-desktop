cask "vhs-dev-tools-desktop" do
  version "1.1.3"
  sha256 "12f16b1eb76f70b2d8c6ab392935e877a333a7d16162677cec1c5e76ffe91253"

  url "https://github.com/Vihat-Software/dev-tools-desktop/releases/download/v#{version}/dev-tools-desktop-macos-arm64-zip.zip"
  name "Dev Tools"
  desc "Menu-bar dev tools tray app (JSON/JWT/date/cron viewer etc.) by Vihat Software"
  homepage "https://vihatsoftware.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  # arm64-only for now — release-desktop.sh has not produced an Intel (x86_64)
  # build yet. Add `arch arm: "arm64", intel: "x86_64"` + a second sha256 once
  # one exists, and swap the `arch` interpolation back into the url below.
  depends_on arch: :arm64
  depends_on :macos

  app "Dev Tools.app"

  zap trash: [
    "~/Library/Application Support/vhs.devtools.desktop",
    "~/Library/Caches/vhs.devtools.desktop",
    "~/Library/Preferences/vhs.devtools.desktop.plist",
    "~/Library/Saved Application State/vhs.devtools.desktop.savedState",
  ]

  caveats <<~EOS
    This build is not signed/notarized by Apple yet. If macOS blocks it with
    "cannot be opened because the developer cannot be verified", run:

      xattr -cr "/Applications/Dev Tools.app"

    or right-click the app in Finder and choose Open once.
  EOS
end
