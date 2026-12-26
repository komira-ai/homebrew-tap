class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.172/mopm-0.0.172-macos-arm64.tar.gz"
      sha256 "ddb2ecf20825c063072a882ee036cbb752644efeea4cdc7187702a0322bee710"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.172/mopm-0.0.172-linux-aarch64.tar.gz"
      sha256 "ab40017e6de85efeed69d147c6c507b7cb391a4b18241e744e2efeb493161c24"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.172/mopm-0.0.172-linux-x86_64.tar.gz"
      sha256 "104d1ce89440d59ad9d7f3c15a8e97eb8c2eb619cabd3357c1d7211c64976be6"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
