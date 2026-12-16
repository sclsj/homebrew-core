class Libmikmod < Formula
  desc "Portable sound library"
  homepage "https://mikmod.sourceforge.net/"
  url "https://downloads.sourceforge.net/project/mikmod/libmikmod/3.3.17/libmikmod-3.3.17.tar.gz"
  sha256 "5bc13934eea726d6a8d6494ddce76b5a56a0388c1439bc48b857e384b164726b"
  license "LGPL-2.0-or-later"

  livecheck do
    url :stable
    regex(%r{url=.*?/libmikmod[._-](\d+(?:\.\d+)+)\.t}i)
  end


  bottle do
    root_url "https://github.com/sclsj/homebrew-12/releases/download/monterey-arm64-batch-49871904505"
    sha256 cellar: :any, arm64_monterey: "5faf00024f6a0848cb651c0673e85eebc3c5c9ab5bb89d7dd64a90c9a3f9364a"
  end

  deny_network_access!

  def install
    mkdir "macbuild" do
      # macOS has CoreAudio, but ALSA, SAM9407 and ULTRA are not supported
      system "../configure", "--prefix=#{prefix}", "--disable-alsa",
                             "--disable-sam9407", "--disable-ultra"
      system "make", "install"
    end
  end

  test do
    system bin/"libmikmod-config", "--version"
  end
end
