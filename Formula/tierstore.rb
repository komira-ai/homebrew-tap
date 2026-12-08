class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.249/tierstore-0.3.249-macos-arm64.tar.gz"
      sha256 "1fdfab341cb4e30ef112ecc1256d9ae2a3ebc3bb1221e9383183f933b57013a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.249/tierstore-0.3.249-linux-aarch64.tar.gz"
      sha256 "65d996cffd075ae52d7af8938367e56df3beb64cf8edc897db24057a13c051d2"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.249/tierstore-0.3.249-linux-x86_64.tar.gz"
      sha256 "4b98937dbaa67bdd4a0243ba2437cb010a71783af9ce008f271aaa9ec5674ff5"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
