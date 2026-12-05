class KombajnpdfPng2jpeg < Formula
  desc "Narzędzie CLI do konwersji plików .png na .jpeg i vice-versa"
  homepage "https://github.com/kombajnlabs/kombajnpdf.png2jpeg"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.1.0/png2jpeg_1.1.0_darwin_amd64.tar.gz"
      sha256 "c60eba5799a484698241914aed0ebad5f3fc0d2a989e80b1ce99ffa29758b505"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.1.0/png2jpeg_1.1.0_darwin_arm64.tar.gz"
      sha256 "bec83fac5eeecbd0990fd475c2330118e5287d96d7196ec802b4300eb8dc82d5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.1.0/png2jpeg_1.1.0_linux_amd64.tar.gz"
      sha256 "867ab6cf885c1b54ba4a430d1333a7fab2cd05abb82088024b104a300be6fa60"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.1.0/png2jpeg_1.1.0_linux_arm64.tar.gz"
      sha256 "12ff69b4e61ef3269f0f697b324e12aac1fbd2890e22ca8092c322823bf907e8"
    end
  end

  def install
    bin.install "png2jpeg"
  end

  test do
    system "#{bin}/png2jpeg", "--help"
  end
end
