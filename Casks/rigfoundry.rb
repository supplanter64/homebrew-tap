cask "rigfoundry" do
  version "0.2.0-beta.11"
  sha256 "baae465ab23c7d15d3cf82a0a21a9b2627a944c47c3e1dcb3d504dfb213ed07c"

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
