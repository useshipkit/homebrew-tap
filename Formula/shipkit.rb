class Shipkit < Formula
  desc "Open-source iOS & Android SDK and App Quality Gate (API Diff, Size, Optimize, LinkMap, Assets.car, Privacy, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.3.2/shipkit-1.3.2-macos-universal.tar.gz"
  version "1.3.2"
  sha256 "5234a82874e61481914854561747ee40ad5a97d49a6a9ed550f2d99efee5b76f"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
