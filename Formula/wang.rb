class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.167.tar.gz"
  sha256 "58d043fa253eafc4fc370ad75e3aad015fcd494481a72856aae9d1e51c7fdb9a"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.166", shell_output("#{bin}/wangc --version")
  end
end
