cask "purerequest" do
  version "0.1.3"
  sha256 "999d014d86bdb0fe7e98d3eca605bf615d0975fa7b83914c27a5295f4eca3a93"

  url "https://github.com/piotrzielinski1994/purerequest/releases/download/v#{version}/purerequest_#{version}_universal.dmg"
  name "purerequest"
  desc "HTTP request client"
  homepage "https://github.com/piotrzielinski1994/purerequest"

  app "purerequest.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/purerequest.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.purerequest",
    "~/Library/Caches/com.pzielinski.purerequest",
    "~/Library/Preferences/com.pzielinski.purerequest.plist",
    "~/Library/Saved Application State/com.pzielinski.purerequest.savedState",
  ]
end
