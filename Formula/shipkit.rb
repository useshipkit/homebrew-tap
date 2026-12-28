class Shipkit < Formula
  desc "Open-source iOS & Android SDK and App Quality Gate (API Diff, Size, LinkMap, Assets.car, Privacy, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.2.0/shipkit-1.2.0-macos-universal.tar.gz"
  version "1.2.0"
  sha256 "9ad013371a9adda1dcc448a45f1d972c0bf218937b8b26c315bc88f0b1e106c7"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
