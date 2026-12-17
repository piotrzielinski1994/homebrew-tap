cask "pureplayer" do
  version "0.3.5"
  sha256 "353ba5ae31f2fe9878c3552454ee3808773b7ea2aeda0942d60827ecdf99080c"

  url "https://github.com/piotrzielinski1994/pureplayer/releases/download/v#{version}/pureplayer_#{version}_universal.dmg"
  name "pureplayer"
  desc "Minimal, keyboard-driven desktop video player"
  homepage "https://github.com/piotrzielinski1994/pureplayer"

  app "pureplayer.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/pureplayer.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.pzielinski.pureplayer",
    "~/Library/Caches/com.pzielinski.pureplayer",
    "~/Library/Preferences/com.pzielinski.pureplayer.plist",
    "~/Library/Saved Application State/com.pzielinski.pureplayer.savedState",
  ]
end
