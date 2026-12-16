class Mpck < Formula
  desc "Check MP3 files for errors"
  homepage "https://checkmate.gissen.nl/"
  url "https://checkmate.gissen.nl/checkmate-0.22.tar.gz"
  sha256 "104e5002c4796759c3fdbb987c531f82236bd622399e323b2a406c88ed82cad5"
  license "GPL-2.0-or-later"

  livecheck do
    url "https://checkmate.gissen.nl/download.php"
    regex(/href=.*?checkmate[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49866054718"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "16e9a6bd74c60a2d7d57ed8a8f0975338d69755a33e382602152ff567c84fba2"
  end

  deny_network_access!

  def install
    system "./configure", "--disable-dependency-tracking",
                          "--prefix=#{prefix}"
    system "make", "install"
  end

  test do
    system bin/"mpck", test_fixtures("test.mp3")
  end
end
