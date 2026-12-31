class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.136.tar.gz"
  sha256 "fb9ea56f198c51a2d60a2f798eab781419c890f52e29fd3ba88333524a6a8253"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.136", shell_output("#{bin}/wangc --version")
  end
end
