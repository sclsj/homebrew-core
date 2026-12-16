class Snowball < Formula
  desc "Stemming algorithms"
  homepage "https://snowballstem.org"
  url "https://github.com/snowballstem/snowball/archive/refs/tags/v3.2.1.tar.gz"
  sha256 "78f19c30ce2a3c571db1a475dadfb341ac4fd9addafc411da88db94463b665c4"
  license "BSD-3-Clause"


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49861419920"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "437ef892cf3eef736fab96d3ae8cc6c7171da4ee962f81b69dad05180b6fee90"
  end

  deny_network_access!

  def install
    system "make"

    lib.install "libstemmer.a"
    include.install Dir["include/*"]
    pkgshare.install "examples"
  end

  test do
    (testpath/"test.txt").write("connection")
    cp pkgshare/"examples/stemwords.c", testpath
    system ENV.cc, "stemwords.c", "-L#{lib}", "-lstemmer", "-o", "test"
    assert_equal "connect\n", shell_output("./test -i test.txt")
  end
end
