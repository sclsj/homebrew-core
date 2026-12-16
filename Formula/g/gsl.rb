class Gsl < Formula
  desc "Numerical library for C and C++"
  homepage "https://www.gnu.org/software/gsl/"
  url "https://ftpmirror.gnu.org/gsl/gsl-2.9.tar.gz"
  mirror "https://ftp.gnu.org/gnu/gsl/gsl-2.9.tar.gz"
  sha256 "9af74cd9f2dde82f36eb9bab12b6c56e408f2f635f56e0b117cb29ba6dd1b31e"
  license "GPL-3.0-or-later"


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49818143832"
    sha256 cellar: :any, arm64_monterey: "62e48bc8331cedd5057af021e9812b595a27cdd2667f3f54f9a315ca2567941c"
  end

  deny_network_access!

  def install
    system "./configure", *std_configure_args.reject { |s| s["--disable-debug"] }
    system "make"
    system "make", "install"
  end

  test do
    system bin/"gsl-randist", "0", "20", "cauchy", "30"
  end
end
