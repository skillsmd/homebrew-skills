class Skills < Formula
  desc "A CLI for managing skills for AI coding assistants"
  homepage "https://github.com/skillsmd/skillscli"
  version "0.1.4"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/skillsmd/skillscli/releases/download/v0.1.4/skills-macos-aarch64.tar.gz"
      sha256 "65840bd07649a91fdc97d0c768248512027f58ecbd53192e0830b8127033e076"
    else
      url "https://github.com/skillsmd/skillscli/releases/download/v0.1.4/skills-macos-x86_64.tar.gz"
      sha256 "ed633396dc4b1422ba1fea045bfbc3759c572701ce81ec42c734cc391e18364a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/skillsmd/skillscli/releases/download/v0.1.4/skills-linux-x86_64.tar.gz"
      sha256 "3b803a1ebd65c648d33e430f233459b11aa1a14b3ce2147c9da1ef7238fc8598"
    end
  end

  def install
    bin.install "skills"
  end

  test do
    system "#{bin}/skills", "--version"
    system "#{bin}/skills", "--help"
  end
end
