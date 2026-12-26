cask "anylinuxfs-gui" do
  version "0.8.4"
  sha256 "95ecb446b48bff5a4e9417096cd98ddb56e5f0a1cad6b0f3fcb01bb2e1312d97"

  url "https://github.com/fenio/anylinuxfs-gui/releases/download/v#{version}/anylinuxfs-gui_#{version}_aarch64.dmg"
  name "anylinuxfs GUI"
  desc "GUI for mounting Linux filesystems"
  homepage "https://github.com/fenio/anylinuxfs-gui"

  depends_on arch: :arm64
  depends_on formula: "nohajc/anylinuxfs/anylinuxfs"
  depends_on :macos

  app "anylinuxfs-gui.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/anylinuxfs-gui.app"]
  end

  zap trash: [
    "~/Library/Caches/com.anylinuxfs.gui",
    "~/Library/Preferences/com.anylinuxfs.gui.plist",
  ]
end
