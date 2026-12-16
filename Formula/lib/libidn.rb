class Libidn < Formula
  desc "International domain name library"
  homepage "https://www.gnu.org/software/libidn/"
  url "https://ftpmirror.gnu.org/libidn/libidn-1.44.tar.gz"
  mirror "https://ftp.gnu.org/gnu/libidn/libidn-1.44.tar.gz"
  sha256 "499608bab3a65650a0ea52888c13a8deebe3f71408e319acd9ec52e02eb13959"
  license any_of: ["GPL-2.0-or-later", "LGPL-3.0-or-later"]


  depends_on "pkgconf" => :build

  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49832552627"
    sha256 cellar: :any, arm64_monterey: "2822fa30e868bcd16b58100dbbb0d96425f7ba78297cd6952a886a6d20160ad5"
  end

  deny_network_access!

  def install
    system "./configure", "--disable-csharp",
                          "--with-lispdir=#{elisp}",
                          *std_configure_args
    system "make", "install"
  end

  test do
    ENV["CHARSET"] = "UTF-8"
    system bin/"idn", "räksmörgås.se", "blåbærgrød.no"
  end
end
