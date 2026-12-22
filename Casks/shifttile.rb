cask "shifttile" do
  version "1.0.52"
  sha256 "a6ddea1e86febacaa63b467dd9a7335b79e2cc10846873c40fcf0b2f3e8179d3"

  url "https://github.com/ir77/homebrew-shifttile/releases/download/v#{version}/ShiftTile-v#{version}.dmg"
  name "ShiftTile"
  desc "Hybrid macOS window manager with manual snapping and adjacent auto-resizing"
  homepage "https://github.com/ir77/homebrew-shifttile"

  depends_on macos: :sonoma

  app "ShiftTile.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/ShiftTile.app"],
        must_succeed: false
  end

  uninstall quit: "com.shifttile.app"

  zap trash: [
    "~/Library/Preferences/com.shifttile.app.plist",
  ]
end
