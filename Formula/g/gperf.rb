class Gperf < Formula
  desc "Perfect hash function generator"
  homepage "https://www.gnu.org/software/gperf/"
  url "https://ftpmirror.gnu.org/gperf/gperf-3.3.tar.gz"
  mirror "https://ftp.gnu.org/gnu/gperf/gperf-3.3.tar.gz"
  sha256 "fd87e0aba7e43ae054837afd6cd4db03a3f2693deb3619085e6ed9d8d9604ad8"
  license "GPL-3.0-or-later"


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49814906951"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "4e06337546bc30506d1a636951edb30220479363bab665b1fe2abb2f8db87dd6"
  end

  deny_network_access!

  def install
    system "./configure", "--prefix=#{prefix}"
    system "make", "install"
  end

  test do
    assert_match "TOTAL_KEYWORDS 3",
      pipe_output(bin/"gperf", "homebrew\nfoobar\ntest\n")
  end
end
