class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.127.tar.gz"
  sha256 "45aad07d9825d9dd98e3a6d3a93bfb89e3b81a65cb6613493a0ac645c68c91fa"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.127", shell_output("#{bin}/wangc --version")
  end
end
