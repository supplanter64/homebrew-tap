cask "rigbuilder" do
  version "0.2.0-beta.13"
  sha256 "9973bb8b427d9bdff4bab2a54f7b9861043cb64256ee5fdcb927294a6e10e0e5"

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
