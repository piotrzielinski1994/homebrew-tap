cask "puredeck" do
  version "0.1.0"
  sha256 "a83e64860f949509593532d2b26525424c01783cbb06a930b1e54d451827e297"

  url "https://github.com/piotrzielinski1994/puredeck/releases/download/v#{version}/puredeck_#{version}_universal.dmg"
  name "puredeck"
  desc "Keyboard-driven, file-based desktop flashcards app"
  homepage "https://github.com/piotrzielinski1994/puredeck"

  app "puredeck.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/puredeck.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.puredeck",
    "~/Library/Caches/com.pzielinski.puredeck",
    "~/Library/Preferences/com.pzielinski.puredeck.plist",
    "~/Library/Saved Application State/com.pzielinski.puredeck.savedState",
  ]
end
