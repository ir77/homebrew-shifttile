cask "shifttile" do
  version "1.0.53"
  sha256 "fe4d8eb570b22fab1985d17f149319129a2f9c93362b738c3888c78757bcfd7c"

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
