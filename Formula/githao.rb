class Githao < Formula
  desc "Interactive Git history and branch graph for the terminal"
  homepage "https://github.com/chihhaocooly/githao"
  version "0.1.2"

  on_arm do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.2/githao-v0.1.2-macos-arm64.zip"
    sha256 "b4f60d17c0804564b0935b5bbc4b994bd41fd1daff08d62a930b5db7c8356a72"
  end

  on_intel do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.2/githao-v0.1.2-macos-x86_64.zip"
    sha256 "4521e689497828cec16cdb06a0d87af938a7613fe8a0c25232b909f231447595"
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
