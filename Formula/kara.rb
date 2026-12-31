class Kara < Formula
  desc "Offline-first declarative DSL for industrial automation, agriculture, and edge AI"
  homepage "https://github.com/karawangdev/kara"
  url "https://github.com/karawangdev/kara/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "f342dce0e1580073a3c56ed8eb8453158972168711b625eb3b14959a42b0ff0d"
  license "AGPL-3.0-only"

  depends_on "karawangdev/tap/wang"

  def install
    system "make"
    bin.install "karac"
  end

  test do
    assert_match "karac 1.1.1", shell_output("#{bin}/karac --version")
  end
end
