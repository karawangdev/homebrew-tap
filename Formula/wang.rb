class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.88.tar.gz"
  sha256 "571e4676f1845438f48ae4c483373556c1a706d5d525966efee3e858d42269dd"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.88", shell_output("#{bin}/wangc --version")
  end
end
