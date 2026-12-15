cask "dgrid" do
  version "1.9.0"
  sha256 "6d5df30bec24fbb5bb85c42e8ae0e4d506fa51b51616ec2de5ccfcd7a7a6e61f"

  url "https://github.com/sschlesier/dgrid/releases/download/v#{version}/DGrid_#{version}_aarch64.dmg"
  name "DGrid"
  desc "Modern MongoDB GUI application"
  homepage "https://github.com/sschlesier/dgrid"

  depends_on :macos

  app "DGrid.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/DGrid.app"]
  end

  zap trash: [
    "~/.dgrid",
    "~/Library/Preferences/com.dgrid.app.plist",
  ]
end
