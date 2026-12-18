cask "purequery" do
  version "0.3.2"
  sha256 "428f49352bd05a1696aee0afd9c808c9ffb32ba8339865ed06087e189b2233eb"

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
