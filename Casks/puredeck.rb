cask "puredeck" do
  version "0.2.1"
  sha256 "8e40061ce9a4b2e8158e04f57cf9c8929aed2183c3a4287cbedc4128035eff29"

  url "https://github.com/piotrzielinski1994/puredeck/releases/download/v#{version}/puredeck_#{version}_universal.dmg"
  name "puredeck"
  desc "Keyboard-driven, file-based desktop flashcards app"
  homepage "https://github.com/piotrzielinski1994/puredeck"

  app "puredeck.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/puredeck.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.puredeck",
    "~/Library/Caches/com.pzielinski.puredeck",
    "~/Library/Preferences/com.pzielinski.puredeck.plist",
    "~/Library/Saved Application State/com.pzielinski.puredeck.savedState",
  ]
end
