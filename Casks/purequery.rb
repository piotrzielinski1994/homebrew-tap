cask "purequery" do
  version "0.3.0"
  sha256 "ba1ad0749eb661dc7873f4857463fab322c74bf2e9541e93289dddcf60174c2b"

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
