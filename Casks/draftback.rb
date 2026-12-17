cask "draftback" do
  version "0.1.0"
  sha256 "7ecae07097f172b298608bda0ba12b2b412b099e80e8ca170192dbaeaa8a0c91"

  url "https://github.com/sonnguyen2000-github/draftback/releases/download/v#{version}/Draftback-v#{version}-macos-arm64.dmg"
  name "Draftback"
  desc "100% offline, encrypted desktop draft-recovery daemon for macOS"
  homepage "https://github.com/sonnguyen2000-github/draftback"

  depends_on arch: :arm64

  app "Draftback.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Draftback.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.draftback.draftback",
    "~/Library/Preferences/com.draftback.app.plist",
    "~/Library/LaunchAgents/com.draftback.app.plist",
  ]
end
