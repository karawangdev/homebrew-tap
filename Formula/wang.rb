class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.170.tar.gz"
  sha256 "e6bf9d3f804b538106cb8bc5c74782106be0953481bb9305eee2a592ced91566"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.168", shell_output("#{bin}/wangc --version")
  end
end
