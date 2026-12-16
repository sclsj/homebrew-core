class Agedu < Formula
  desc "Unix utility for tracking down wasted disk space"
  homepage "https://www.chiark.greenend.org.uk/~sgtatham/agedu/"
  url "https://www.chiark.greenend.org.uk/~sgtatham/agedu/agedu-20260410.3622eda.tar.gz"
  version "20260410"
  sha256 "37be3c0de116b4fa44d390cca929248fd2e12586ef22aca9474a009c568e561c"
  license "MIT"
  head "https://git.tartarus.org/simon/agedu.git", branch: "main"

  livecheck do
    url :homepage
    regex(/href=.*?agedu[._-]v?(\d+(?:\.\d+)*)(?:[._-][\da-z]+)?\.t/i)
  end


  depends_on "cmake" => :build

  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49914391886"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "34c7e53fc1c03a8f918d22f69aadf82d9d32442e7c927f9ca5a8c2dc3d18ca89"
  end

  deny_network_access!

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system bin/"agedu", "-s", "."
    assert_path_exists testpath/"agedu.dat"
  end
end
