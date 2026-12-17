cask "purequery" do
  version "0.3.1"
  sha256 "716ea96cdca8c1e9a687d5f87331eeaba9676ad111eaa9728c2bc94ee9536ca7"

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
