class Krwg < Formula
  desc "Unified launcher (krwg / kw) for KarawangDev languages Wang (.wg) and Kara (.kr)"
  homepage "https://github.com/karawangdev/krwg"
  url "https://github.com/karawangdev/krwg/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7f907294dfcfa283364c106c6362b9846db44f000682d7d265f78716301cb853"
  license "AGPL-3.0-only"

  depends_on "karawangdev/tap/wang"
  depends_on "karawangdev/tap/kara"

  def install
    bin.install "krwg"
    bin.install_symlink "krwg" => "kw"
  end

  test do
    out = shell_output("#{bin}/krwg --version")
    assert_match "wangc", out
    assert_match "karac", out
  end
end
