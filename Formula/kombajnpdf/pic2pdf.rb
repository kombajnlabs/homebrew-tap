module Kombajnpdf
  class Pic2pdf < Formula
    desc "Narzędzie CLI do konwersji zdjęć do formatu PDF"
    homepage "https://github.com/kombajnlabs/kombajnpdf.pic2pdf"
    version "1.0.0"

    on_macos do
      if Hardware::CPU.intel?
        url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/latest/download/pic2pdf_darwin_amd64.tar.gz"
        sha256 "TUTAJ_WPROWADZ_SUME_SHA256"
      end
      if Hardware::CPU.arm?
        url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/latest/download/pic2pdf_darwin_arm64.tar.gz"
        sha256 "TUTAJ_WPROWADZ_SUME_SHA256"
      end
    end

    on_linux do
      if Hardware::CPU.intel?
        url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/latest/download/pic2pdf_linux_amd64.tar.gz"
        sha256 "TUTAJ_WPROWADZ_SUME_SHA256"
      end
      if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
        url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/latest/download/pic2pdf_linux_arm64.tar.gz"
        sha256 "TUTAJ_WPROWADZ_SUME_SHA256"
      end
    end

    def install
      bin.install "pic2pdf"
    end

    test do
      system "#{bin}/pic2pdf", "--help"
    end
  end
end
