cask "pureplayer" do
  version "0.1.0"
  sha256 "329290e687c3c84aae0cbd467accd47cb753d9aab55efcfdb4d3e4e8258126f4"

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