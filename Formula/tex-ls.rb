class TexLs < Formula
  desc "LaTeX and BibTeX language server, formatter, and linter"
  homepage "https://github.com/backmatter/tex-ls"
  version "0.1.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.9/tex-ls-aarch64-apple-darwin.tar.gz"
      sha256 "96c9b948c7bb6ff79c1f935baabc92f701f3ded016240b76415a018190157074"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.9/tex-ls-x86_64-apple-darwin.tar.gz"
      sha256 "599ea38a45f8b5ecdc5c377b211393bf2b19fa8d0f925a2ff50cf406b174fb3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.9/tex-ls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6c3f356754dff8be9f97c725c6154ef777d824ae6589f981189c71a0e452b815"
    end
    on_intel do
      url "https://github.com/backmatter/tex-ls/releases/download/v0.1.9/tex-ls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb4662d6489869a9bf9f8a8735f4ae35beb6110cfe470926346eebda39825a74"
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
