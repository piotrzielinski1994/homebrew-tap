cask "puredeck" do
  version "0.2.3"
  sha256 "e6f6a99549413cb52f23366c0f4c0da88658898692825fb2f09aa12b85846e0e"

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
