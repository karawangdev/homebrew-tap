class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.174.tar.gz"
  sha256 "7497ecc9ad19e4cd5b61447d8e884425f038c5a971016cfcfd87aa0d9ee2b02d"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.173", shell_output("#{bin}/wangc --version")
  end
end
