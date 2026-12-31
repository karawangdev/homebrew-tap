class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.177.tar.gz"
  sha256 "7179a20455c5fb569a042cd00f443aaed46ef2de7a855184e07ffbe85c0c8df1"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.173", shell_output("#{bin}/wangc --version")
  end
end
