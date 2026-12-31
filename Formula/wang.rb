class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.164.tar.gz"
  sha256 "81838237fa27fa9b6fb70f64729c79db2debf1d1673e33af0b485f3a207ca2ff"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.164", shell_output("#{bin}/wangc --version")
  end
end
