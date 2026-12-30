class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.110.tar.gz"
  sha256 "46b20ef446043d9ec68656758021f79c39e9366791511613ac33652d3c0a6326"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.110", shell_output("#{bin}/wangc --version")
  end
end
