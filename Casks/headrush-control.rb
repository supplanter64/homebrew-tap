cask "headrush-control" do
  arch arm: "-arm64", intel: ""

  version "1.5.1"
  sha256 arm:   "89e7d83b0b5e07439b2f06083ce5f4d8de436e68f8c7be5ca4484feb6b63128a",
         intel: "a4340f8f387a302fb4584daef75767694604372c3017c2338b88a3d600afb194"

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
