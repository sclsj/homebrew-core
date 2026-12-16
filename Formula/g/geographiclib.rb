class Geographiclib < Formula
  desc "C++ geography library"
  homepage "https://geographiclib.sourceforge.io/"
  url "https://github.com/geographiclib/geographiclib/archive/refs/tags/r2.7.tar.gz"
  sha256 "5aaca14cd75f13aa2690273d76e88e8ddf4aeb267d6be2c3e0ba948deb9ceea5"
  license "MIT"
  head "https://github.com/geographiclib/geographiclib.git", branch: "main"

  livecheck do
    url :stable
    regex(/^r(\d+(?:\.\d+)+)$/i)
  end


  depends_on "cmake" => :build

  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49918637156"
    sha256 cellar: :any, arm64_monterey: "a2ab3f4e7a2037fc015b3dbd1d583ebbf40152ace9ba757b43fb9fbf9c687ddf"
  end

  deny_network_access!

  def install
    args = ["-DEXAMPLEDIR="]
    system "cmake", "-S", ".", "-B", "build", *args, *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system bin/"GeoConvert", "-p", "-3", "-m", "--input-string", "33.3 44.4"
  end
end
