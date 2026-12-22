cask "pureplayer" do
  version "0.3.6"
  sha256 "747f0aa50aafca85bc84b8c03a1a5b3be8c77c4a7052a52736ac7564efe95d43"

  url "https://github.com/piotrzielinski1994/pureplayer/releases/download/v#{version}/pureplayer_#{version}_universal.dmg"
  name "pureplayer"
  desc "Minimal, keyboard-driven desktop video player"
  homepage "https://github.com/piotrzielinski1994/pureplayer"

  app "pureplayer.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/pureplayer.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.pureplayer",
    "~/Library/Caches/com.pzielinski.pureplayer",
    "~/Library/Preferences/com.pzielinski.pureplayer.plist",
    "~/Library/Saved Application State/com.pzielinski.pureplayer.savedState",
  ]
end
