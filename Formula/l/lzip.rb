class Lzip < Formula
  desc "LZMA-based compression program similar to gzip or bzip2"
  homepage "https://www.nongnu.org/lzip/"
  url "https://download.savannah.nongnu.org/releases/lzip/lzip-1.26.tar.gz"
  mirror "https://download-mirror.savannah.gnu.org/releases/lzip/lzip-1.26.tar.gz"
  sha256 "641cf30961525cbe3b340cc883436c8854e9f5032f459f444de4782b621e6572"
  license "GPL-2.0-or-later"

  livecheck do
    url "https://download.savannah.gnu.org/releases/lzip/"
    regex(/href=.*?lzip[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49794795467"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "cdc8b638ccce0891ccfcc014bdfd9accc5a064f8cc55cfe9f8b296a746f58d85"
  end

  deny_network_access!

  def install
    system "./configure", "--prefix=#{prefix}",
                          "CXX=#{ENV.cxx}",
                          "CXXFLAGS=#{ENV.cflags}"
    system "make", "check"
    ENV.deparallelize
    system "make", "install"
  end

  test do
    path = testpath/"data.txt"
    original_contents = "." * 1000
    path.write original_contents

    # compress: data.txt -> data.txt.lz
    system bin/"lzip", path
    refute_predicate path, :exist?

    # decompress: data.txt.lz -> data.txt
    system bin/"lzip", "-d", "#{path}.lz"
    assert_equal original_contents, path.read
  end
end
