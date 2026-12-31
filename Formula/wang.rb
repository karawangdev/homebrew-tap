class Wang < Formula
  desc "Fast, offline-first programming language for CLI tools and tiny native binaries"
  homepage "https://github.com/karawangdev/wang"
  url "https://github.com/karawangdev/wang/archive/refs/tags/v0.1.139.tar.gz"
  sha256 "6d7cb0e8d15beabfa37963a2edad1758210dd0a77d87c1cd36b8015365c1eced"
  license "AGPL-3.0-only"

  def install
    system "make"
    bin.install "wangc"
  end

  test do
    assert_match "wangc 0.1.139", shell_output("#{bin}/wangc --version")
  end
end
