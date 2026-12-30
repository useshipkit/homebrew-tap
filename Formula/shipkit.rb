class Shipkit < Formula
  desc "Open-source iOS & Android SDK and App Quality Gate (API Diff, Size, Optimize, LinkMap, Assets.car, Privacy, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.3.3/shipkit-1.3.3-macos-universal.tar.gz"
  version "1.3.3"
  sha256 "3c289bca5f80f69933575d0d765d16a736ac6fbba0169cbbb67af7c89839e2e6"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
