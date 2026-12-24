class Mdlp < Formula
  desc "Fast, tiny (51 KB) multi-platform media downloader CLI written in Wang"
  homepage "https://github.com/madnaen/mdlp"
  url "https://github.com/madnaen/mdlp/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "93faad29a43f13f3cc393f996306c4e6d2fcc21be2ae12b5ae81a551bd8f365a"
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
