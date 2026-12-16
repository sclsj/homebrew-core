class Roll < Formula
  desc "CLI program for rolling a dice sequence"
  homepage "https://matteocorti.github.io/roll/"
  url "https://github.com/matteocorti/roll/releases/download/v2.7.0/roll-2.7.0.tar.gz"
  sha256 "9e116501aaa0c8f954d31a86e8cf6dee5d98ee35a5e8e5b025646c4bee741533"
  license "GPL-2.0-or-later"


  head do
    url "https://github.com/matteocorti/roll.git", branch: "master"
    depends_on "autoconf" => :build
    depends_on "automake" => :build
  end

  on_macos do
    depends_on "pkgconf" => :build
  end

  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49921958727"
    sha256 cellar: :any_skip_relocation, arm64_monterey: "e22b223f34a9d457925d9fd8aaf69fa22b922f3574127a7ae0bd7ed8be03f880"
  end

  deny_network_access!

  def install
    system "./regen.sh" if build.head?
    system "./configure", "--disable-debug", "--disable-dependency-tracking",
                          "--prefix=#{prefix}"
    system "make", "install"
  end

  test do
    system bin/"roll", "1d6"
  end
end
