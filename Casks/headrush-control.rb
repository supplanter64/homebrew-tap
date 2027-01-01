cask "headrush-control" do
  arch arm: "-arm64", intel: ""

  version "1.5.0"
  sha256 arm:   "2294996704e932fa47fcea722bfc8dadd8505a51681e9d544aead0784f69bd7e",
         intel: "294bd6d3caf8cbb701e5d50411179d81baedc198d368c0dc94babd58a4f8c1c0"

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
