class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.217.tar.gz"
  sha256 "a7e3571cb22d207b706be5175d3098dca60c7183849f4a530d0801cd9f651e64"
  license "AGPL-3.0-only"

  def install
    system "make", "wangc"
    bin.install "wangc"
    pkgshare.install "std"
    %w[wang wang_ir wang_lsp wang_fmt wang_pkg wang_test].each do |tool|
      system "./wangc", "build", "--strip", "tools/#{tool}.wg", "-o", tool
      bin.install tool
    end
  end

  test do
    assert_match "wangc 0.1.217", shell_output("#{bin}/wangc --version")
    assert_match "wang 0.1.217", shell_output("#{bin}/wang version")
    assert_predicate bin/"wang_ir", :executable?
    assert_predicate bin/"wang_lsp", :executable?
    assert_predicate bin/"wang_fmt", :executable?
    assert_predicate bin/"wang_pkg", :executable?
    assert_predicate bin/"wang_test", :executable?
    assert_predicate pkgshare/"std/http.wg", :exist?
  end
end
