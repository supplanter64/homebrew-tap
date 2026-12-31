cask "headrush-control" do
  arch arm: "-arm64", intel: ""

  version "1.4.1"
  sha256 arm:   "49ef30f23fd070e26dcb8b95069c5438f4b393d54338c50a865bd41a47c0cec9",
         intel: "f052d700393f48af4888805277fe469b5c47cbcccfe01a9141126aca600c55d3"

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
