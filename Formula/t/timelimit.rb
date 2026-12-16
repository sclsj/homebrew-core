class Timelimit < Formula
  desc "Limit a process's absolute execution time"
  homepage "https://devel.ringlet.net/sysutils/timelimit/"
  url "https://devel.ringlet.net/files/sys/timelimit/timelimit-1.9.5.tar.xz"
  sha256 "96b39c61a850d3395eaf4dde5fd22c290854d42ff69f192b12aef05d99d5ddbb"
  license "BSD-2-Clause"
  head "https://gitlab.com/timelimit/timelimit.git", branch: "master"

  livecheck do
    url "https://devel.ringlet.net/files/sys/timelimit/"
    regex(/href=.*?timelimit[._-]v?(\d+(?:\.\d+)+)\.t/i)
  end


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49861419920"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "a97b2e3fb92e4fd63e69edb09cb9b1aeceb13d3aa19ff7801c8191e994312d0e"
  end

  deny_network_access!

  def install
    # don't install for specific users
    inreplace "Makefile", "-o ${BINOWN} -g ${BINGRP}", ""
    inreplace "Makefile", "-o ${SHAREOWN} -g ${SHAREGRP}", ""

    args = %W[LOCALBASE=#{prefix} MANDIR=#{man}/man]

    system "make", "check", *args
    system "make", "install", *args
  end

  test do
    assert_match "timelimit: sending warning signal 15",
      shell_output("#{bin}/timelimit -p -t 1 sleep 5 2>&1", 143).chomp
  end
end
