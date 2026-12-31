class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.161.tar.gz"
  sha256 "704658ba36106fd6322d5c29a6a128a11e7008593577bf108777055c93696e5e"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.161", shell_output("#{bin}/wangc --version")
  end
end
