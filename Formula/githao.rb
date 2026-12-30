class Githao < Formula
  desc "Interactive Git history and branch graph for the terminal"
  homepage "https://github.com/chihhaocooly/githao"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/chihhaocooly/githao/releases/download/v0.1.4/githao-v0.1.4-macos-arm64.zip"
      sha256 "04821779fe96ffe283cc11ab82a874c44d849957036fa2c1086d3f8f1a4d8704"
    end

    on_intel do
      url "https://github.com/chihhaocooly/githao/releases/download/v0.1.4/githao-v0.1.4-macos-x86_64.zip"
      sha256 "0d3ec11c6fb69dc7fd23a48b5b53946a839ac3dacc58b063c0d740d67fedafaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chihhaocooly/githao/releases/download/v0.1.4/githao-v0.1.4-linux-arm64.tar.gz"
      sha256 "341e645a721233d1b90e27161581db3f0ede9e957c41508f6a4134efc1780174"
    end

    on_intel do
      url "https://github.com/chihhaocooly/githao/releases/download/v0.1.4/githao-v0.1.4-linux-x86_64.tar.gz"
      sha256 "fb7a97fde800cbe7813b3b135129b37e6d9beb38537635fed762ef9e794c61d7"
    end
  end

  def install
    bin.install "githao"
  end

  test do
    assert_equal "githao #{version}", shell_output("#{bin}/githao --version").strip
    assert_match "[main]", shell_output("#{bin}/githao --demo --print")
  end
end
