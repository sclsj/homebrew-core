class Vttest < Formula
  desc "Test compatibility of VT100-compatible terminals"
  homepage "https://invisible-island.net/vttest/"
  url "https://invisible-mirror.net/archives/vttest/vttest-20251205.tgz"
  sha256 "cd6886f9aefe6a3f6c566fa61271a55710901a71849c630bf5376aa984bf77cc"
  license "BSD-3-Clause"

  livecheck do
    url "https://invisible-mirror.net/archives/vttest/"
    regex(/href=.*?vttest[._-]v?(\d+(?:[.-]\d+)*)\.t/i)
  end


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49890718958"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "0897b09d3aef02f7cc4c276a4e4bfa4222aa1c94cae8d1e40e615837756af3fd"
  end

  deny_network_access!

  def install
    system "./configure", "--prefix=#{prefix}", "--mandir=#{man}"
    system "make"
    system "make", "install"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vttest -V")
  end
end
