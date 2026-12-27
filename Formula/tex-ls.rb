class TexLs < Formula
  desc "LaTeX and BibTeX language server, formatter, and linter"
  homepage "https://github.com/backmatter/tex-ls"
  version "0.1.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.10/tex-ls-aarch64-apple-darwin.tar.gz"
      sha256 "19784beb69ea032a0b32b135daee1eaff8e5043b0892bbe3766252459f19fdbb"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.10/tex-ls-x86_64-apple-darwin.tar.gz"
      sha256 "d285337dc211afa2b9cc99093659b48f8deb19db2d261e32597bcce4d8f40e1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.10/tex-ls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d2763d9b2495e4cb1a43ad1e0fa6dc973f368d8b0b9855cb3fabc210327ccced"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.10/tex-ls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a66274a68e85e81264346154b39419632e141855b2a3bcb227a82ed7aa889f8"
    end
  end

  def install
    bin.install "tex-ls"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tex-ls --version")
    (testpath/"main.tex").write("\\section{Hello}\nA short paragraph.\n")
    system bin/"tex-ls", "--no-config", "format", "main.tex"
    system bin/"tex-ls", "--no-config", "format", "--check", "main.tex"
    system bin/"tex-ls", "--no-config", "check", "main.tex"
  end
end
