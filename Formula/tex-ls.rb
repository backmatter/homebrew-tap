class TexLs < Formula
  desc "LaTeX and BibTeX language server, formatter, and linter"
  homepage "https://github.com/backmatter/tex-ls"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.8/tex-ls-aarch64-apple-darwin.tar.gz"
      sha256 "7a907bc2ab698752f3b74312b2ceb267a1fa2a4f30c0dde65d0625b993547782"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.8/tex-ls-x86_64-apple-darwin.tar.gz"
      sha256 "e04fa76338fd7856345d9da1cbdcca804c598ced9cb88d3e63ea74aa7b19eea0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.8/tex-ls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "70db7678b8cf7471e85993d1d00a703f402be0cc5f2f204fbd6ecbd586759086"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.8/tex-ls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5ea1cc776af389299ac0c910b9084b2426ec80d9433576fb905d0f964597590b"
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
