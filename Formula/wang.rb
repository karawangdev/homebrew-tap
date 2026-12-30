class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.116.tar.gz"
  sha256 "7a747d457d2fd9406b8d4c1ed8b38e0f631ad2e01b364b4fa74c07648160ed40"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.116", shell_output("#{bin}/wangc --version")
  end
end
