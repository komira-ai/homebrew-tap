class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.311/tierstore-0.3.311-macos-arm64.tar.gz"
      sha256 "882a94de760205460c72e22b30158832e7547755cba243485287c06103105cfc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.311/tierstore-0.3.311-linux-aarch64.tar.gz"
      sha256 "b457de4f4aeb321a97f1275483a5862aed7fb56b90e830fb6f53b3647e0c45f7"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.311/tierstore-0.3.311-linux-x86_64.tar.gz"
      sha256 "5b4c339f51cb21a9e629ebf50289547ce84ab5f6cd6dbf78799bb9102a4eeb83"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
