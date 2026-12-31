class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.163.tar.gz"
  sha256 "fd3277d71577fac85ef9ad381b64bcf375a1b4ddaa791340c69e51015d5186b6"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.163", shell_output("#{bin}/wangc --version")
  end
end
