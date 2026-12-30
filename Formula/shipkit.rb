class Shipkit < Formula
  desc "Open-source iOS & Android SDK and App Quality Gate (API Diff, Size, Optimize, LinkMap, Assets.car, Privacy, MCP)"
  homepage "https://useshipkit.com"
  url "https://github.com/useshipkit/homebrew-tap/releases/download/v1.4.0/shipkit-1.4.0-macos-universal.tar.gz"
  version "1.4.0"
  sha256 "1bee03a7beb2f51bb70aeba755d2021b7ce470a9ec26507385422d59d21d49d6"
  license "MIT"

  depends_on :macos

  def install
    bin.install "shipkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shipkit --version")
  end
end
