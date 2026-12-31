cask "rigbuilder" do
  version "0.2.0-beta.15"
  sha256 "d4391e235781842ba501c209c5a2d4831446e34060efbd6933fae51ff1f202b6"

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
