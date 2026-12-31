cask "headrush-control" do
  arch arm: "-arm64", intel: ""

  version "1.4.2"
  sha256 arm:   "6665b1ff2f2fa389f4f19d55964c12bec19b70ce8d86b63dd926080f638d8975",
         intel: "2122099c74d8ade7c0f2f86affbf1a37f97ee9f2c48a26cfa60d079e8a00f714"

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
