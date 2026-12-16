class Krep < Formula
  desc "High-Performance String Search Utility"
  homepage "https://github.com/davidesantangelo/krep"
  url "https://github.com/davidesantangelo/krep/archive/refs/tags/v4.0.0.tar.gz"
  sha256 "475b6e831c3288544e2fc116011c9d951bf97559a41d3caf7eb9d014488d305d"
  license "BSD-2-Clause"


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49860257960"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "6022b25a5b8a88c1e42c16c6ccee3eab34eebec7f8f5d7c9fb0e2741e46bb4bc"
  end

  deny_network_access!

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match version.major_minor.to_s, shell_output("#{bin}/krep -v")

    text_file = testpath/"file.txt"
    text_file.write "This should result in one match"

    output = shell_output("#{bin}/krep -c 'match' #{text_file}").strip
    assert_match "1", output
  end
end
