class Shipkit < Formula
  desc "Open-source iOS & Android SDK and App Quality Gate (API Diff, Size, Optimize, LinkMap, Assets.car, Privacy, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.3.1/shipkit-1.3.1-macos-universal.tar.gz"
  version "1.3.1"
  sha256 "6824b05e239a1e93ca3a3c8b2e1a148a45356e91e417307d83f5dd309135b97d"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
