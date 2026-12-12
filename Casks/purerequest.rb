cask "purerequest" do
  version "0.1.2"
  sha256 "fe8627ba0a2a65e26c7763ccde388abf7cc63db6a4d703f3a308ee55040bb01f"

  url "https://github.com/piotrzielinski1994/purerequest/releases/download/v#{version}/purerequest_#{version}_universal.dmg"
  name "purerequest"
  desc "HTTP request client"
  homepage "https://github.com/piotrzielinski1994/purerequest"

  app "purerequest.app"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/purerequest.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.purerequest",
    "~/Library/Caches/com.pzielinski.purerequest",
    "~/Library/Preferences/com.pzielinski.purerequest.plist",
    "~/Library/Saved Application State/com.pzielinski.purerequest.savedState",
  ]
end
