cask "ply" do
  version "1.1.1"
  sha256 "161cf0adc5d047c90f14d0acd263d48f0bdf7113e1c388ed80ee7d52688c7827"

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
