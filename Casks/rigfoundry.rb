cask "rigfoundry" do
  version "0.2.0-beta.11"
  sha256 "54c5f22badb045c3b98703ff14fa93d83bf2d8ff7b39e9e69bfd3ee0cceb9212"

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
