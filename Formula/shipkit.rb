class Shipkit < Formula
  desc "Open-source iOS & Android SDK and App Quality Gate (API Diff, Size, Optimize, LinkMap, Assets.car, Privacy, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.3.0/shipkit-1.3.0-macos-universal.tar.gz"
  version "1.3.0"
  sha256 "fdee070467216e351567e97953e7047d1a9f58637653872ef122c27ef126e90c"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
