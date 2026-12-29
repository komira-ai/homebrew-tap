class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.173/mopm-0.0.173-macos-arm64.tar.gz"
      sha256 "52259aedc5611f944be26f49ce648cc040b96448a28a7fa77fe163aa890f2ef8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.173/mopm-0.0.173-linux-aarch64.tar.gz"
      sha256 "e3f6b9d1f696ce6dbe9cde53e2b0485c85636f37d7813c70c285078dbdc58065"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.173/mopm-0.0.173-linux-x86_64.tar.gz"
      sha256 "7d4e1a86f39435eb1a59760c5f2e26dd9d6b7f69e573e4cf556d1db35650c688"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
