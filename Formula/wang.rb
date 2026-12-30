class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.94.tar.gz"
  sha256 "8f9f6d5b3a0b1f55ce3ef25fd55048abc8aa2ec9f53e2867f033bd51afec03ff"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.94", shell_output("#{bin}/wangc --version")
  end
end
