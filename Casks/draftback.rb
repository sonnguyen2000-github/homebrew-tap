cask "draftback" do
  version "0.1.4"
  sha256 "34484df54251a0061f801ef8c707524149feda96911dee6aeb07a8b7e04a9e22"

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
