class Githao < Formula
  desc "Interactive Git history and branch graph for the terminal"
  homepage "https://github.com/chihhaocooly/githao"
  version "0.1.3"

  on_arm do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.3/githao-v0.1.3-macos-arm64.zip"
    sha256 "518080fdcb01787a545efa165fb1dd82d198995d1a44b2febede8a9419fff4a9"
  end

  on_intel do
    url "https://github.com/chihhaocooly/githao/releases/download/v0.1.3/githao-v0.1.3-macos-x86_64.zip"
    sha256 "2fed8009d608352f60d80d96f5d749383ab04ab14012ba5bf9907d17905461b9"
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
