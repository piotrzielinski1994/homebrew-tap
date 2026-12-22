cask "purequery" do
  version "0.3.3"
  sha256 "1d367369d7d1ea63facc4d7de19888c084d7a494c04b0c012c80ddd6963c01be"

  url "https://github.com/piotrzielinski1994/purequery/releases/download/v#{version}/purequery_#{version}_universal.dmg"
  name "purequery"
  desc "Minimal, keyboard-driven desktop database client"
  homepage "https://github.com/piotrzielinski1994/purequery"

  app "purequery.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/purequery.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.purequery",
    "~/Library/Caches/com.pzielinski.purequery",
    "~/Library/Preferences/com.pzielinski.purequery.plist",
    "~/Library/Saved Application State/com.pzielinski.purequery.savedState",
  ]
end
