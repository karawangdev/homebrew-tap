class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.144.tar.gz"
  sha256 "35d725ec15034d7e32317a7548387d2dfcf699206140c3463894458753ba1ebb"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.144", shell_output("#{bin}/wangc --version")
  end
end
