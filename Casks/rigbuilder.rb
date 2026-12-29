cask "rigbuilder" do
  version "0.2.0-beta.13"
  sha256 "12d50aa3cb14bc17bbd855240f00b8df08d9b3568452c87882e9ed1468e769b7"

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
