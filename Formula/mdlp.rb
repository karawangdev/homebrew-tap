class Mdlp < Formula
  desc "Fast, tiny (51 KB) multi-platform media downloader CLI written in Wang"
  homepage "https://github.com/madnaen/mdlp"
  url "https://github.com/madnaen/mdlp/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "36a85f256930e770ec9aac7c70080f7bc7b97b346411ab3d8fb516f0281ab571"
  license "MIT"

  depends_on "karawangdev/tap/wang" => :build

  def install
    system "make"
    bin.install "mdlp"
  end

  test do
    assert_match "mdlp 0.3.0", shell_output("#{bin}/mdlp --version")
  end
end
