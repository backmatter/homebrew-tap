class Texe < Formula
  desc "Reproducible LaTeX environment for scientific writing"
  homepage "https://github.com/backmatter/texe"
  version "0.1.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/texe/releases/download/v0.1.22/texe-aarch64-macos.tar.gz"
      sha256 "23ecfdb5e47f5ee6381dae3920ca3e6e464076c69c31b51946287ad7d7eeb855"
    end
    on_intel do
      url "https://github.com/backmatter/texe/releases/download/v0.1.22/texe-x86_64-macos.tar.gz"
      sha256 "800acb710e26bc0c35ae546be7bded0cb85d3f02ad9115e1601640de33e18e26"
    end
  end

  depends_on :macos

  def install
    bin.install "bin/texe", "bin/pqty", "bin/pqty-fls"
    doc.install "README.md", "LICENSE", "PDFJS-LICENSE"
  end

  test do
    assert_match "texe #{version}", shell_output("#{bin}/texe --version")
  end
end
