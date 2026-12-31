class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.176.tar.gz"
  sha256 "6962700873a7ef1aba1a1e33891edab7cbe5fb7aba09ccf98347a0a7de4cc631"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.173", shell_output("#{bin}/wangc --version")
  end
end
