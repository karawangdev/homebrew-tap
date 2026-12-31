class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.169.tar.gz"
  sha256 "75938a961343a2037bcc550dcf7281fd5d4177ef76be6843cc70a60c6034f4cc"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.168", shell_output("#{bin}/wangc --version")
  end
end
