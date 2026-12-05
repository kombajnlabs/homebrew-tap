class KombajnpdfPic2pdf < Formula
  desc "Narzędzie CLI do konwersji zdjęć do formatu PDF"
  homepage "https://github.com/kombajnlabs/kombajnpdf.pic2pdf"
  version "1.1.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v#{version}/pic2pdf_v#{version}_darwin_amd64.tar.gz"
      sha256 "bc73ca95853c2836540f8a5474e9c19dbaf71721cb6aff276cb4e8d2fef6b451"
    end
    if Hardware::CPU.arm?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v#{version}/pic2pdf_v#{version}_darwin_arm64.tar.gz"
      sha256 "36d59cbe20130ce7f7b844fae14c96a05e54860c7bdce3c7488d7981662be286"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v#{version}/pic2pdf_v#{version}_linux_amd64.tar.gz"
      sha256 "5d7373f44cb3b6cb10527918267fa4e3fd108d680fb6ba88e7388dd1fdee266f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/kombajnlabs/kombajnpdf.pic2pdf/releases/download/v#{version}/pic2pdf_v#{version}_linux_arm64.tar.gz"
      sha256 "8242dbe39097450ff3fdee8c45a078f7ed57936c7ddea00bde6cc972ecb8db9c"
    end
  end

  def install
    bin.install "pic2pdf"
  end

  test do
    system "#{bin}/pic2pdf", "--help"
  end
end
