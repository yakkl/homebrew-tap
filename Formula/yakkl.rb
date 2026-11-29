# Generated from the release list by `yakkl-release-manifest homebrew`; do not edit by hand.
# Homebrew formula for the YAKKL CLI
# Install: brew tap yakkl/tap && brew install yakkl

class Yakkl < Formula
  desc "YAKKL CLI — governance and lifecycle for AI-written code"
  homepage "https://yakkl.com"
  version "0.125.0"
  license "PROPRIETARY"

  on_macos do
    on_arm do
      url "https://releases.yakkl.com/yakkl/stable/yakkl-v0.125.0-aarch64-apple-darwin.zip"
      sha256 "d50ab063568cec3fea68f78c17d42de126acf94afa0178fe5af94f91c69ecfb0"
    end
  end

  def install
    bin.install "yakkl"
    bin.install "yakkl-daemon"
    bin.install "yakkl-updater" if File.exist?("yakkl-updater")
    bin.install "yakkl-setup" if File.exist?("yakkl-setup")
    bin.install "yakkl-uninstall" if File.exist?("yakkl-uninstall")
  end

  def caveats
    <<~EOS
      The YAKKL CLI is installed as `yakkl`.

        yakkl --help
        yakkl update          # check for software updates
        yakkl upgrade         # change your plan (tier)

      The first run of `yakkl` sets up your YAKKL home folder (~/.yakkl).

      `brew uninstall yakkl` removes the programs and leaves your YAKKL data
      in place. To remove the data too, run `yakkl-uninstall` first.

      Desktop:
        brew install --cask yakkl
    EOS
  end

  test do
    assert_match "yakkl #{version}", shell_output("#{bin}/yakkl --version")
    if (bin/"yakkl-setup").exist?
      # Sets up a home in Homebrew's test folder and starts nothing.
      ENV["HOME"] = testpath.to_s
      system bin/"yakkl-setup", "--component", "cli"
    end
  end
end
