class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.141.tar.gz"
  sha256 "fad2508ca7d795c7e29ede937c767b06ec6f09a6b2daa290068490bb03ad7549"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.141", shell_output("#{bin}/wangc --version")
  end
end
