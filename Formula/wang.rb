class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f4e017a7e2e3ec933e3766b5f4829f916918001888f1292b03f97f3e648e336f"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.0", shell_output("#{bin}/wangc --version")
  end
end
