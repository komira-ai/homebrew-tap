class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.158/mopm-0.0.158-macos-arm64.tar.gz"
      sha256 "3041ba7595b5f9ca202655f00df3bd0ab48c4badd81fca0a91acf02bf56d263b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.158/mopm-0.0.158-linux-aarch64.tar.gz"
      sha256 "b729b592dcec973bb30c63135051053572956177e6980950525a6c23eba041a3"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.158/mopm-0.0.158-linux-x86_64.tar.gz"
      sha256 "7bad34b1db47fde43be70834e131d3b373f24818d80dfe1d34e84ff82bbd3d0e"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
