class Lr < Formula
  desc "File list utility with features from ls(1), find(1), stat(1), and du(1)"
  homepage "https://github.com/leahneukirchen/lr"
  url "https://github.com/leahneukirchen/lr/archive/refs/tags/v2.0.1.tar.gz"
  sha256 "c7c4a57169e1396f17a09b05b19456945c8bb5e55001c5a870b083c0b4a23cd8"
  license "MIT"
  head "https://github.com/leahneukirchen/lr.git", branch: "master"


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49875067824"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "8792f11477ec485d6900d74bccc38d495240159c0d83bce195a1c19d2b6f288b"
  end

  deny_network_access!

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match(/^\.\n(.*\n)?\.bazelrc\n/, shell_output("#{bin}/lr -1"))
  end
end
