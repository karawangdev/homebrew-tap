class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.182.tar.gz"
  sha256 "13db7103bd2e867fe2f6ef66cd783d6fd3afc20ead136d4fef6e01a9e5a594a5"
  license "AGPL-3.0-only"

  def install
    system "make", "wangc"
    bin.install "wangc"
    %w[wang_ir wang_lsp wang_fmt wang_pkg wang_test].each do |tool|
      system "./wangc", "build", "--strip", "tools/#{tool}.wg", "-o", tool
      bin.install tool
    end
  end

  test do
    assert_match "wangc 0.1.182", shell_output("#{bin}/wangc --version")
    assert_predicate bin/"wang_ir", :executable?
    assert_predicate bin/"wang_lsp", :executable?
    assert_predicate bin/"wang_fmt", :executable?
    assert_predicate bin/"wang_pkg", :executable?
    assert_predicate bin/"wang_test", :executable?
  end
end
