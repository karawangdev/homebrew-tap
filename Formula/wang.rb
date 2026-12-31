class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.171.tar.gz"
  sha256 "78da236a661b2603323a6ab9b8df04e72af15c7cbbe42a07876bf6f5a5339df1"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.171", shell_output("#{bin}/wangc --version")
  end
end
