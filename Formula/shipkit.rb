class Shipkit < Formula
  desc "Open-source iOS & Android SDK and App Quality Gate (API Diff, Size, Optimize, LinkMap, Assets.car, Privacy, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.3.4/shipkit-1.3.4-macos-universal.tar.gz"
  version "1.3.4"
  sha256 "e70b9cb71bfb3b4c3b8b39dd2eb5957757209acbf5241694a8794bcd4485a96a"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
