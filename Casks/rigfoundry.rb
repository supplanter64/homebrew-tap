cask "rigfoundry" do
  version "0.2.0-beta.11"
  sha256 "a7a0ba655d34de2a24382ac8d4e5c42846ac3dcebf3d049c27fa8f461c8432f0"

  url "https://github.com/supplanter64/RigFoundry/releases/download/v#{version}/RigFoundry_#{version}_universal.dmg"
  name "RigFoundry"
  desc "Standalone guitar multi-effects rig host with NAM, IR, AU/VST3/LV2, and LAN remote"
  homepage "https://github.com/supplanter64/RigFoundry"

  app "RigFoundry.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/RigFoundry.app"]
  end

  zap trash: [
    "~/Library/Application Support/RigFoundry",
    "~/Library/Caches/com.rigfoundry.desktop",
    "~/Library/Preferences/com.rigfoundry.desktop.plist",
  ]
end
