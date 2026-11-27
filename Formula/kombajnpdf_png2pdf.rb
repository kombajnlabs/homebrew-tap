class KombajnpdfPng2jpeg < Formula
  desc "Narzędzie CLI do konwersji plików .png na .jpeg i vice-versa"
  homepage "https://github.com/kombajnlabs/kombajnpdf.png2jpeg"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.0.0/png2jpeg_1.0.0_darwin_amd64.tar.gz"
      sha256 "b9025c7dab8c3caaa00fbedf8b3b57ee4e91127853f4664545fcf8295ea2e88c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.0.0/png2jpeg_1.0.0_darwin_arm64.tar.gz"
      sha256 "13cfca8a9cfb7d2cf10e7785760c8a25b72878f9dea6594ef9784d8169d6c724"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.0.0/png2jpeg_1.0.0_linux_amd64.tar.gz"
      sha256 "9767aefb17b77095a2e4b7970d921d21e453f34aa568ef489169cc46d857b6f2"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kombajnlabs/kombajnpdf.png2jpeg/releases/download/v1.0.0/png2jpeg_1.0.0_linux_arm64.tar.gz"
      sha256 "cb550bce69b1130cbef9ca20633db6e9580bc1f8969df8e09c2fc0ab3b06b0e4"
    end
  end

  def install
    bin.install "png2jpeg"
  end

  test do
    system "#{bin}/png2jpeg", "--help"
  end
end
