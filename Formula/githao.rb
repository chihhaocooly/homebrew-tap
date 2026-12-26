class Githao < Formula
  desc "Interactive Git history and branch graph for the terminal"
  homepage "https://github.com/chihhaocooly/githao"
  version "0.1.1"

  on_arm do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.1/githao-v0.1.1-macos-arm64.zip"
    sha256 "cc1b974abf62fc14c76238be00b0b60a59ca469eb7d5fdfe819c09732d4f5f15"
  end

  on_intel do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.1/githao-v0.1.1-macos-x86_64.zip"
    sha256 "c9edfdbcc758b317259cf16101d325525510f9c624c7981929ddfe63c071ec67"
  end

  depends_on :macos

  def install
    bin.install "githao"
  end

  test do
    assert_equal "githao #{version}", shell_output("#{bin}/githao --version").strip
    assert_match "[main]", shell_output("#{bin}/githao --demo --print")
  end
end
