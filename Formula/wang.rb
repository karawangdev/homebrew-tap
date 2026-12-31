class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.173.tar.gz"
  sha256 "f9595e5b9eaacafc70ef5e27143c645b312b5475ff6448e5795e8b7fb2878894"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.173", shell_output("#{bin}/wangc --version")
  end
end
