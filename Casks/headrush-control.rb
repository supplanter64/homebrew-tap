cask "headrush-control" do
  arch arm: "-arm64", intel: ""

  version "1.4.0"
  sha256 arm:   "770bb122e098107dd7610c180c7a8b31f363a5b7fbbfe13c282db9d108373a36",
         intel: "75b63922b36b3d148454dd2413240fe9d63246ca83b0c565973e9c6c603b14ed"

  url "https://github.com/supplanter64/headrush-control/releases/download/v#{version}/HeadRush.Control-#{version}#{arch}.dmg"
  name "HeadRush Control"
  desc "Standalone desktop app and LAN bridge for HeadRush Flex Prime, Core, and Prime processors"
  homepage "https://github.com/supplanter64/headrush-control"

  app "HeadRush Control.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/HeadRush Control.app"]
  end

  zap trash: [
    "~/Library/Application Support/HeadRush Control",
    "~/Library/Caches/com.headrushcontrol.app",
    "~/Library/Preferences/com.headrushcontrol.app.plist",
    "~/.config/headrush-control",
  ]
end
