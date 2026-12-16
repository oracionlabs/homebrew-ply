cask "ply" do
  version "1.1.7"
  sha256 "d71ebf509ca1d7432ae6202ca09da1c77cb5538e5d22875ab5b5b2285971397e"

  url "https://github.com/oracionlabs/Ply/releases/download/v#{version}/Ply-#{version}.zip"
  name "Ply"
  desc "Free Mac window switcher — ⌘Tab for windows, not just apps"
  homepage "https://oracionlabs.com/ply/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Ply.app"

  zap trash: [
    "~/Library/Preferences/com.oracionlabs.Ply.plist",
    "~/Library/Logs/Ply.log",
  ]

  caveats <<~EOS
    Ply needs these privacy permissions (System Settings → Privacy & Security):
      • Input Monitoring — for ⌘Tab
      • Accessibility — to focus the chosen window
      • Screen Recording — for thumbnails

    First open: right-click Ply.app → Open (builds are not Apple-notarized yet).
    Then relaunch from the menu bar after granting permissions.

    Upgrade later with:
      brew upgrade --cask ply
  EOS
end
