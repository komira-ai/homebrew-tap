class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.214/tierstore-0.3.214-macos-arm64.tar.gz"
      sha256 "a6314bf46b5a8667b42188e7ccb4977f2d878143d93a972165d6390ef9bcb2c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.214/tierstore-0.3.214-linux-aarch64.tar.gz"
      sha256 "08512cb55f95a249a1aebaa635a23d8c0b0cf3f1a5820ab427ba7b356f2af16f"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.214/tierstore-0.3.214-linux-x86_64.tar.gz"
      sha256 "9db4c27f1881bf6ddf71393ebbda802bf7157160f476cc6141b3b401bf5024d2"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
