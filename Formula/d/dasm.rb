class Dasm < Formula
  desc "Macro assembler with support for several 8-bit microprocessors"
  homepage "https://dasm-assembler.github.io/"
  url "https://github.com/dasm-assembler/dasm/archive/refs/tags/v2.20.18.tar.gz"
  sha256 "6cae2ff107c7447d601366f75a1dad86504deff7fe4c0181c145dbc83e249aaf"
  license "GPL-2.0-or-later"
  version_scheme 1


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49854115597"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "71be9563ad51944fc50f8ba93de8bd7add63daeddaeaef79e1d05d8794ee82d8"
  end

  deny_network_access!

  def install
    system "make"
    prefix.install "bin", "docs", "machines"
  end

  test do
    path = testpath/"a.asm"
    path.write <<~ASM
      ; Instructions must be preceded by whitespace
        processor 6502
        org $c000
        jmp $fce2
    ASM

    system bin/"dasm", path
    code = (testpath/"a.out").binread.unpack("C*")
    assert_equal [0x00, 0xc0, 0x4c, 0xe2, 0xfc], code
  end
end
