class TexLs < Formula
  desc "LaTeX and BibTeX language server, formatter, and linter"
  homepage "https://github.com/backmatter/tex-ls"
  version "0.1.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.7/tex-ls-aarch64-apple-darwin.tar.gz"
      sha256 "c7388af977b035fe4ad1a884067caf126100b52d0939766358f8a758671011c8"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.7/tex-ls-x86_64-apple-darwin.tar.gz"
      sha256 "b56876f8ed4d517e366ce003a23fbafab0a078c7c6336b661a750503497b98f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.7/tex-ls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ad370e54ce1d72dec578458c65ec500eef618e5a3165c9df1b5d05edcbe4ef1f"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.7/tex-ls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6135e4676702cf72e93caf25c8dfce4174c7a30a2e271ba97cb956d242068592"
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
