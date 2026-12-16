cask "notchall" do
  version :latest
  sha256 :no_check

  url "https://github.com/niruvai/notchall/releases/latest/download/NotchAll.zip"
  name "NotchAll"
  desc "Turns the MacBook notch into a control center: music, calendar, clipboard and more"
  homepage "https://www.nirobislam.com/notchall"

  depends_on macos: :sonoma

  app "NotchAll.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/NotchAll.app"],
        must_succeed: false
  end

  uninstall quit: "com.nirobislam.notchall"

  zap trash: [
    "~/Library/Application Support/NotchAll",
    "~/Library/Preferences/com.nirobislam.notchall.plist",
  ]
end
