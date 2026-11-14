class KombajnpdfPic2pdf < Formula
  desc "Narzędzie CLI do konwersji zdjęć do formatu PDF"
  homepage "https://github.com/kombajnlabs/kombajnpdf.pic2pdf"
  version "1.0.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v1.0.0/pic2pdf_1.0.0_darwin_amd64.tar.gz"
      sha256 "f60490a3afeee07152321aff06f1774d584e58b5572bd15765644541143c06a9"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v1.0.0/pic2pdf_1.0.0_darwin_arm64.tar.gz"
      sha256 "0184961fa47bbc66ee104ef114acd6431206f21ec4e9a552b0f49b4729b4295e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v1.0.0/pic2pdf_1.0.0_linux_amd64.tar.gz"
      sha256 "fe7beb3f3dfd0b95a76902ffbf908d064bbaf0bc486caf4bd84627b93706e6e2"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v1.0.0/pic2pdf_1.0.0_linux_arm64.tar.gz"
      sha256 "555b36914db44f6b4b136beccf6a1709c569e0632088a2a5fef9721afd755f3c"
    end
  end

  def install
    bin.install "pic2pdf"
  end

  test do
    system "#{bin}/pic2pdf", "--help"
  end
end
