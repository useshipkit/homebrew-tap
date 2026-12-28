class Shipkit < Formula
  desc "Open-source iOS & Android SDK Quality Gate (API Diff, Size Diff, Privacy Manifest, SemVer, Audit, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.0.0/shipkit-1.0.0-macos-universal.tar.gz"
  version "1.0.0"
  sha256 "38f28100b6dbd23135fdc360f6d4efcb55c9f28755d2a2cef2db90e3770c6672"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
