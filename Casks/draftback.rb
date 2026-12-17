cask "draftback" do
  version "0.1.2"
  sha256 "d724766a37bba3a6418b22f8f021ad1da01d8ad3214c9ab601731d37aba2bc94"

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
