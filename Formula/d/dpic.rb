class Dpic < Formula
  desc "Implementation of the GNU pic \"little language\""
  homepage "https://ece.uwaterloo.ca/~aplevich/dpic/"
  url "https://ece.uwaterloo.ca/~aplevich/dpic/dpic-2025.08.01.tar.gz"
  sha256 "0f38f5c1e91518826cb2c6e95624b390d1808efadc0402f83911512f0ce726c3"
  license "BSD-2-Clause"

  livecheck do
    url :homepage
    regex(/href=["']?dpic[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49844675159"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "23dbf70490dc833eaa6eaa2a67410dff43dd4afa4509b8c401eef384a2dcf764"
  end

  deny_network_access!

  def install
    system "./configure", *std_configure_args
    system "make"
    bin.install "dpic"
  end

  test do
    (testpath/"test.pic").write <<~EOS
      .PS
      down; box; arrow; ellipse; arrow; circle
      move down
      left; box; arrow; ellipse; arrow; circle
      [ right; box; arrow; circle; arrow down from last circle.s; ellipse ] \
        with .w at (last circle,1st ellipse)
      .PE
    EOS
    system bin/"dpic", "-g", "test.pic"
  end
end
