cask "purerequest" do
  version "0.1.0"
  sha256 "b51a8e9d63e1a97c3b24e7843b38b9afbe151b67f8c07e46246cd5323fbe3008"

  url "https://github.com/piotrzielinski1994/purerequest/releases/download/v#{version}/purerequest_#{version}_universal.dmg"
  name "purerequest"
  desc "HTTP request client"
  homepage "https://github.com/piotrzielinski1994/purerequest"

  app "purerequest.app"

  zap trash: [
    "~/Library/Application Support/com.pzielinski.purerequest",
    "~/Library/Caches/com.pzielinski.purerequest",
    "~/Library/Preferences/com.pzielinski.purerequest.plist",
    "~/Library/Saved Application State/com.pzielinski.purerequest.savedState",
  ]
end
