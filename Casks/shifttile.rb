cask "shifttile" do
  version "1.0.51"
  sha256 "db711faa2b5f226b4eb124e1fa1ec8fff70941fe5ad92117c91801c8b7a8c0e7"

  url "https://github.com/ir77/homebrew-shifttile/releases/download/v#{version}/ShiftTile-v#{version}.dmg"
  name "ShiftTile"
  desc "Hybrid macOS window manager combining manual snapping with adjacent auto-resizing"
  homepage "https://github.com/ir77/homebrew-shifttile"

  depends_on macos: ">= :sonoma"

  app "ShiftTile.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/ShiftTile.app"],
                   must_succeed: false
  end

  uninstall quit: "com.shifttile.app"

  zap trash: [
    "~/Library/Preferences/com.shifttile.app.plist",
  ]
end
