cask "rigbuilder" do
  version "0.2.0-beta.12"
  sha256 "dc2d6a74e7a582d10e4a0c2fe4f80178e9cb13f74f6095ac2a1bbf060a95d8e8"

  url "https://github.com/supplanter64/RigBuilder/releases/download/v#{version}/RigBuilder_#{version}_universal.dmg"
  name "RigBuilder"
  desc "Standalone guitar multi-effects rig host with NAM, IR, AU/VST3/LV2, and LAN remote"
  homepage "https://github.com/supplanter64/RigBuilder"

  app "RigBuilder.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/RigBuilder.app"]
  end

  zap trash: [
    "~/Library/Application Support/RigBuilder",
    "~/Library/Caches/com.rigbuilder.desktop",
    "~/Library/Preferences/com.rigbuilder.desktop.plist",
  ]
end
