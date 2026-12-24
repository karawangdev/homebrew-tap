class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "e3a79e2be1570fcdba83ac5d27fd4f58e0079afc4f641cb17ac59ee05e6c16c4"
  license "MIT"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.1", shell_output("#{bin}/wangc --version")
  end
end
