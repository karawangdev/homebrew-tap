class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.168.tar.gz"
  sha256 "bc47a5064bae609afb6016f2b8e891ac537c7548dc8f3a42b0432ca02e155b64"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.168", shell_output("#{bin}/wangc --version")
  end
end
