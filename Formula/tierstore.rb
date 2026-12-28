class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.306/tierstore-0.3.306-macos-arm64.tar.gz"
      sha256 "021c0ea1f310380640e6480af5f34dd84fd3f0e3206dd4fabf845788dbefaa88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.306/tierstore-0.3.306-linux-aarch64.tar.gz"
      sha256 "9499f3a91d7fd0128624cc3c33cf9543b74671884aee8af4d72a00e757e11996"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.306/tierstore-0.3.306-linux-x86_64.tar.gz"
      sha256 "63921ef7682543134fca1b903cf98e1ff46fbe214533980e8075228ded2c32d8"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
