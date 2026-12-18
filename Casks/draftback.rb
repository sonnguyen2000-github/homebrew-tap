cask "draftback" do
  version "0.1.0"
  sha256 "95a686ec9a672e2ad3207cca1e2a39dd5c9068c14d19f476bdf9de27c9f2332f"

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
