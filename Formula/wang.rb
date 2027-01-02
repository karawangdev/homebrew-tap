class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.218.tar.gz"
  sha256 "5bbc72b2d8a7e4df4726f150c63874e245fe66b7f0abb1e00c13374808479b23"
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
    assert_match "wangc 0.1.218", shell_output("#{bin}/wangc --version")
    assert_match "wang 0.1.218", shell_output("#{bin}/wang version")
    assert_predicate bin/"wang_ir", :executable?
    assert_predicate bin/"wang_lsp", :executable?
    assert_predicate bin/"wang_fmt", :executable?
    assert_predicate bin/"wang_pkg", :executable?
    assert_predicate bin/"wang_test", :executable?
    assert_predicate pkgshare/"std/http.wg", :exist?
  end
end
