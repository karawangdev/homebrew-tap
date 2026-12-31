class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.153.tar.gz"
  sha256 "d3a84e1b6d45b92225fba71d5980cfde1fed5a33e11b25c239b8e64cf6f275e3"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.153", shell_output("#{bin}/wangc --version")
  end
end
