cask "rigbuilder" do
  version "0.2.0-beta.14"
  sha256 "04b1554d4b9895e37afeef77d89ad3fa7418e59c8c5b97f4d5782e447069c66b"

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
