class Fzy < Formula
  desc "Fast, simple fuzzy text selector with an advanced scoring algorithm"
  homepage "https://github.com/jhawthorn/fzy"
  url "https://github.com/jhawthorn/fzy/archive/refs/tags/1.1.tar.gz"
  sha256 "93d300d9c6c7063b2c6bda4e08a9704a029ec33f609718cd95443d1a890aff4e"
  license "MIT"
  head "https://github.com/jhawthorn/fzy.git", branch: "master"


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49841044571"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "6da246483415b84688e9da9d859e8e5d15204f2c9e96e0cad31526fe16238f5f"
  end

  deny_network_access!

  def install
    system "make"
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    assert_equal "foo", pipe_output("#{bin}/fzy -e foo", "bar\nfoo\nqux").chomp
  end
end
