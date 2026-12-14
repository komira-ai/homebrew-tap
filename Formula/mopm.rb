class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.165/mopm-0.0.165-macos-arm64.tar.gz"
      sha256 "064338723ad271dfa083f6548ecd0fb26912dd154a3b3faa4f7771adac24c1ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.165/mopm-0.0.165-linux-aarch64.tar.gz"
      sha256 "fcf880e4dc9165a1c58f473561d904143908ac5274116bd08bc7e729b00ea30d"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.165/mopm-0.0.165-linux-x86_64.tar.gz"
      sha256 "b4ca52648d721098ac3922b22a2a00a5029faae694e5561d5c2d21ce411f1bbe"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
