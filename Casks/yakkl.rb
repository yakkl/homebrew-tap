# Generated from the release list by `yakkl-release-manifest homebrew`; do not edit by hand.
# Homebrew cask for YAKKL Desktop
# Install: brew tap yakkl/tap && brew install --cask yakkl
# Live cask file in a tap repo should be named Casks/yakkl.rb

cask "yakkl" do
  version "0.128.1"
  sha256 "a7210591864b65d199165f6538e59341796aaf080f2f04b7727654aa3ef1a0c3"

  url "https://releases.yakkl.com/yakkl/stable/YAKKL_0.128.1_aarch64.dmg"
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
