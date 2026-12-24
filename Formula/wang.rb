class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v2.6.0.tar.gz"
  sha256 "fd729c0a9b87fcb33071d439cf3ec6c6258fbdc79f2a91a12ad54353d315b5cd"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 2.6.0", shell_output("#{bin}/wangc --version")
  end
end
