class TexLs < Formula
  desc "LaTeX and BibTeX language server, formatter, and linter"
  homepage "https://github.com/backmatter/tex-ls"
  version "0.1.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.11/tex-ls-aarch64-apple-darwin.tar.gz"
      sha256 "8a7bdd8bf9a34b05a671b4c8eed551654c9337132e79a24668f242ee6e7a288c"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.11/tex-ls-x86_64-apple-darwin.tar.gz"
      sha256 "b141245b90b42dd888004a75f30b70cbe85dbac9ddf881a157e2bd4d21569d37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.11/tex-ls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "541ba57b769b667bbdde4d8493bd282ab85ffcd8fa9b82c9e57d2dfda43d03b3"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.11/tex-ls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff4fb710a6bb230bafff813df4c364e0ff218590b09b862f71729f0571faa1b0"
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
