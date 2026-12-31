class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.143.tar.gz"
  sha256 "82814344066b9c511808465617bf2ccefe5b59bab2e28fdbf1f275f24328f813"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.143", shell_output("#{bin}/wangc --version")
  end
end
