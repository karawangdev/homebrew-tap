class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.175.tar.gz"
  sha256 "fb418204ba65d1dcb4e45606af846ea33b6bcbb1317d32057190c1d499aa560b"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.173", shell_output("#{bin}/wangc --version")
  end
end
