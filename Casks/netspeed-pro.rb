cask "netspeed-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/niruvai/netspeed-pro/releases/latest/download/NetSpeedPro.zip",
      verified: "github.com/niruvai/netspeed-pro/"
  name "NetSpeed Pro"
  desc "Live internet speed, per-app usage, Wi-Fi signal and speed tests in the menu bar"
  homepage "https://www.nirobislam.com/netspeed"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "NetSpeed Pro.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/NetSpeed Pro.app"],
                   must_succeed: false
  end

  uninstall quit: "com.nirobislam.netspeedpro"

  zap trash: [
    "~/Library/Preferences/com.nirobislam.netspeedpro.plist",
  ]
end
