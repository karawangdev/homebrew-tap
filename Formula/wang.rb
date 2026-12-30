class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.102.tar.gz"
  sha256 "5587d9d9d49fe7b6413ad2feef91e27aea47b870f1cdbc61bbb1d8bd3487845e"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.102", shell_output("#{bin}/wangc --version")
  end
end
