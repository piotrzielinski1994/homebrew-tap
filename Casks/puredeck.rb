cask "puredeck" do
  version "0.4.1"
  sha256 "0fb91ffa0d5ae92eba402e76b8a171844d4f5d13180da29f4e78e9d8990526e2"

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
