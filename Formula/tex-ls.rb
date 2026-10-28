class TexLs < Formula
  desc "LaTeX and BibTeX language server, formatter, and linter"
  homepage "https://github.com/backmatter/tex-ls"
  version "0.1.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.5/tex-ls-aarch64-apple-darwin.tar.gz"
      sha256 "129c7e18203e855b1f72b894a3793481ddf30213d101ead7ba20414226422839"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.5/tex-ls-x86_64-apple-darwin.tar.gz"
      sha256 "585b26d86bd6df24560defe350f8e514bd69a9b3137c450f04fb5d11d5db16a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.5/tex-ls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0200d8d5801351fe599c405bb7c82075bf22267ba16d3d8ddc79c6a66760ede0"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.5/tex-ls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "866e4d695b9413b38270133dc4b4e2ceecc1f12329f802c9b6d443c86b74464b"
    end
  end

  def install
    bin.install "tex-ls"
    pkgshare.install "unicode-math.LICENSE", "unicode-math.NOTICE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tex-ls --version")
    (testpath/"main.tex").write("\\section{Hello}\nA short paragraph.\n")
    system bin/"tex-ls", "--no-config", "format", "main.tex"
    system bin/"tex-ls", "--no-config", "format", "--check", "main.tex"
    system bin/"tex-ls", "--no-config", "lint", "main.tex"
  end
end
