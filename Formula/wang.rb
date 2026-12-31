class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.157.tar.gz"
  sha256 "fadb79f13d5a9e49b0f1b868353ec8e041d821350bc1a6ca089650d33a74e3df"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.157", shell_output("#{bin}/wangc --version")
  end
end
