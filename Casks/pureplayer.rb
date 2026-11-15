cask "pureplayer" do
  version "0.2.1"
  sha256 "95f4e4b6d66f0cd3543bce6efa5f221b19fbe9b673355d9b64793f0c1672b33c"

  url "https://github.com/piotrzielinski1994/pureplayer/releases/download/v#{version}/pureplayer_#{version}_universal.dmg"
  name "pureplayer"
  desc "Minimal, keyboard-driven desktop video player"
  homepage "https://github.com/piotrzielinski1994/pureplayer"

  app "pureplayer.app"

  zap trash: [
    "~/Library/Application Support/com.pzielinski.pureplayer",
    "~/Library/Caches/com.pzielinski.pureplayer",
    "~/Library/Preferences/com.pzielinski.pureplayer.plist",
    "~/Library/Saved Application State/com.pzielinski.pureplayer.savedState",
  ]
end