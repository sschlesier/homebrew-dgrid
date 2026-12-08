cask "dgrid" do
  version "1.8.0"
  sha256 "bffb9051b38ba5f54b8e042ad57f97553ce1e16ebbe13ad0f895dad1583692bb"

  url "https://github.com/sschlesier/dgrid/releases/download/v#{version}/DGrid_#{version}_aarch64.dmg"
  name "DGrid"
  desc "Modern MongoDB GUI application"
  homepage "https://github.com/sschlesier/dgrid"

  depends_on :macos

  app "DGrid.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "DGrid.app"], base: :appdir
  end

  zap trash: [
    "~/.dgrid",
    "~/Library/Preferences/com.dgrid.app.plist",
  ]
end
