class Lavat < Formula
  desc "Lava lamp simulation using metaballs in the terminal"
  homepage "https://github.com/AngelJumbo/lavat"
  url "https://github.com/AngelJumbo/lavat/archive/refs/tags/v3.0.0.tar.gz"
  sha256 "c5364203a75395953560b173fae90c316b753a046acb8f557c9e684eec6d76ba"
  license "MIT"
  head "https://github.com/AngelJumbo/lavat.git", branch: "main"


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49863189188"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "fb7c9ec14526a50e1e6024533ecab1f8f45a2f21f9f3328d5c4e25e0767e7d28"
  end

  deny_network_access!

  def install
    system "make", "PREFIX=#{prefix}", "install"
  end

  test do
    # GUI app
    assert_match "Usage: lavat [OPTIONS]", shell_output("#{bin}/lavat -h")

    require "pty"

    PTY.spawn(bin/"lavat") do |_r, _w, pid|
      sleep 5
    ensure
      Process.kill("TERM", pid)
    end
  end
end
