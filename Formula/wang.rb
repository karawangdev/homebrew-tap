class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.130.tar.gz"
  sha256 "e355037c5a4e28afbc0ca23db134e3eecca3d64c88dc0518e2ab1f28b9b806a6"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.130", shell_output("#{bin}/wangc --version")
  end
end
