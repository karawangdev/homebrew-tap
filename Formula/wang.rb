class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.160.tar.gz"
  sha256 "586521cc76f4fb0aae9ab3fc052361930b76374e5517df3bf6c09fda6a5b83dd"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.160", shell_output("#{bin}/wangc --version")
  end
end
