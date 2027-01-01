class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.213.tar.gz"
  sha256 "51f1a41201a3130eb059d500da3fac6456aaa95195e2fe45d13350feb6e38e47"
  license "AGPL-3.0-only"

  def install
    system "make", "wangc"
    bin.install "wangc"
    %w[wang wang_ir wang_lsp wang_fmt wang_pkg wang_test].each do |tool|
      system "./wangc", "build", "--strip", "tools/#{tool}.wg", "-o", tool
      bin.install tool
    end
  end

  test do
    assert_match "wangc 0.1.213", shell_output("#{bin}/wangc --version")
    assert_match "wang 0.1.213", shell_output("#{bin}/wang version")
    assert_predicate bin/"wang_ir", :executable?
    assert_predicate bin/"wang_lsp", :executable?
    assert_predicate bin/"wang_fmt", :executable?
    assert_predicate bin/"wang_pkg", :executable?
    assert_predicate bin/"wang_test", :executable?
  end
end
