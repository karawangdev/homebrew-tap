class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.129.tar.gz"
  sha256 "49078b44249d8622c870dc99a3474d53e141f0e101d83dd6bcd62b185248702e"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.129", shell_output("#{bin}/wangc --version")
  end
end
