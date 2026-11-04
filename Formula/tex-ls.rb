class TexLs < Formula
  desc "LaTeX and BibTeX language server, formatter, and linter"
  homepage "https://github.com/backmatter/tex-ls"
  version "0.1.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.6/tex-ls-aarch64-apple-darwin.tar.gz"
      sha256 "44e8cc187be439e0bb6329bfe6e31146e3fc20969c54e59a658477e45f901f2b"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.6/tex-ls-x86_64-apple-darwin.tar.gz"
      sha256 "1253f37020b788afd1904a893b71cb44c41fdebf0ec815d443517dfa8bbe3402"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.6/tex-ls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d9490ba13a8384372edd63b7582cd0c4ec1e679e4fe4b518a8a1e3bee14890ed"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.6/tex-ls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8e017b53c4e2221f76d0c6e85371fd9db3e097e90543b69298debe5126a6be26"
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
