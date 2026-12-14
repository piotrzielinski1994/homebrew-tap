cask "puredeck" do
  version "0.2.0"
  sha256 "d5cf47f5c93b26fca75879710da3b3959a7995d11dae1aee7b420a1b52336833"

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
