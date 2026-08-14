cask "purequery" do
  version "0.1.0"
  sha256 "6275bad14d6cd3e79a6c50699b754745aa3db7215efa918180c9ed125a96e485"

  url "https://github.com/piotrzielinski1994/purequery/releases/download/v#{version}/purequery_#{version}_universal.dmg"
  name "purequery"
  desc "Minimal, keyboard-driven desktop database client"
  homepage "https://github.com/piotrzielinski1994/purequery"

  app "purequery.app"

  zap trash: [
    "~/Library/Application Support/com.pzielinski.purequery",
    "~/Library/Caches/com.pzielinski.purequery",
    "~/Library/Preferences/com.pzielinski.purequery.plist",
    "~/Library/Saved Application State/com.pzielinski.purequery.savedState",
  ]
end