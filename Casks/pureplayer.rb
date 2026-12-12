cask "pureplayer" do
  version "0.3.4"
  sha256 "1280f381ca6b2e01234505c6dca2e8592de265491a28bd348a245fa67343db73"

  url "https://github.com/piotrzielinski1994/pureplayer/releases/download/v#{version}/pureplayer_#{version}_universal.dmg"
  name "pureplayer"
  desc "Minimal, keyboard-driven desktop video player"
  homepage "https://github.com/piotrzielinski1994/pureplayer"

  app "pureplayer.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/pureplayer.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.pureplayer",
    "~/Library/Caches/com.pzielinski.pureplayer",
    "~/Library/Preferences/com.pzielinski.pureplayer.plist",
    "~/Library/Saved Application State/com.pzielinski.pureplayer.savedState",
  ]
end
