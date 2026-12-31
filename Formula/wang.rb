class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.149.tar.gz"
  sha256 "fc8ff2e820b7d22c43ed1e0c24e7cd9a6d7c8305c53f09c387941c2929119517"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.149", shell_output("#{bin}/wangc --version")
  end
end
