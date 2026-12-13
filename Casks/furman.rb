cask "furman" do
  version "0.4.2"

  on_arm do
    sha256 "0b9b5828b40ea9f854e8863931780994ca7ac701b622ecdd7f0f9e198d032a45"
    url "https://github.com/fenio/furman/releases/download/v#{version}/Furman_#{version}_aarch64.dmg"
  end

  on_intel do
    sha256 "9062b7c072b7b53e2e74f8d2edb8b6d5b1676c6b2ea2cad893eec183a36ecf02"
    url "https://github.com/fenio/furman/releases/download/v#{version}/Furman_#{version}_x64.dmg"
  end

  name "Furman"
  desc "Dual-pane file manager for macOS"
  homepage "https://github.com/fenio/furman"

  app "Furman.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Furman.app"]
  end

  zap trash: [
    "~/Library/Caches/com.furman.filemanager",
    "~/Library/Preferences/com.furman.filemanager.plist",
  ]
end
