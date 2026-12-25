class Githao < Formula
  desc "Interactive Git history and branch graph for the terminal"
  homepage "https://github.com/chihhaocooly/githao"
  version "0.1.0"

  on_arm do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.0/githao-v0.1.0-macos-arm64.zip"
    sha256 "d35fd52b2ccbc78fec4ebe7ff361d1f3f73b9874da6974eb9b9da1d23133c451"
  end

  on_intel do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.0/githao-v0.1.0-macos-x86_64.zip"
    sha256 "b5a097b3652a66ff4b7aedbd3af077e5b45df3e8d6d1c77616d9173b682e3a10"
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
