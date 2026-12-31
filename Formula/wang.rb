class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.179.tar.gz"
  sha256 "a5d3f73e22827ce71c089c50b439c059f045236513e14b134693cd2d10ae4e6e"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.179", shell_output("#{bin}/wangc --version")
  end
end
