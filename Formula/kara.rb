class Kara < Formula
  desc "Offline-first declarative DSL for industrial automation, agriculture, and edge AI"
  homepage "https://github.com/karawangdev/kara"
  url "https://github.com/karawangdev/kara/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "0d6dab08afebeb4e91b3208ee5c2524f8a7d16ffffe93cccfff0425c309ffcf0"
  license "MIT"

  def install
    system "make"
    bin.install "karac"
  end

  test do
    assert_match "karac 1.1.1", shell_output("#{bin}/karac --version")
  end
end
