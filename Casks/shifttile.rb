cask "shifttile" do
  version "1.0.55"
  sha256 "9c7ed4ce125bc52a66cfbffcb517791b761a981f114fee85470f6a499be638d9"

  url "https://github.com/ir77/homebrew-shifttile/releases/download/v#{version}/ShiftTile-v#{version}.dmg"
  name "ShiftTile"
  desc "Hybrid window manager with manual snapping and adjacent auto-resizing"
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
