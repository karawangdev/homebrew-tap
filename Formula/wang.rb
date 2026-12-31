class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.152.tar.gz"
  sha256 "0f965e102789a73d1c6bd627723d5bd9b41dabe850a406bd127d8fd7d746aafc"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.152", shell_output("#{bin}/wangc --version")
  end
end
