cask "purerequest" do
  version "0.1.1"
  sha256 "bb5ec04bccd51eafcf3e02c592de1ba12b7097f38e1b332b3233b6b70647a769"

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
