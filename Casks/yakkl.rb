# Generated from the release list by `yakkl-release-manifest homebrew`; do not edit by hand.
# Homebrew cask for YAKKL Desktop
# Install: brew tap yakkl/tap && brew install --cask yakkl
# Live cask file in a tap repo should be named Casks/yakkl.rb

cask "yakkl" do
  version "0.125.0"
  sha256 "ef92541f2bf24e9189274f38e9e7987674ce487a92c070876932ef0d1bbfb64a"

  url "https://releases.yakkl.com/yakkl/stable/YAKKL_0.125.0_aarch64.dmg"
  name "YAKKL"
  desc "YAKKL desktop for AI workflow governance"
  homepage "https://yakkl.com"

  depends_on arch: :arm64

  app "YAKKL.app"

  zap trash: [
    "~/Library/Application Support/com.yakkl.desktop",
    "~/Library/Caches/com.yakkl.desktop",
    "~/Library/HTTPStorages/com.yakkl.desktop",
    "~/Library/Logs/com.yakkl.desktop",
    "~/Library/Preferences/com.yakkl.desktop.plist",
    "~/Library/Saved Application State/com.yakkl.desktop.savedState",
  ]

  caveats <<~EOS
    Removing this cask leaves your YAKKL data in place. To remove the data,
    choose Uninstall YAKKL in the app's YAKKL menu, or run
      /Applications/YAKKL.app/Contents/MacOS/yakkl-uninstall
    before you remove the cask.
  EOS
end
