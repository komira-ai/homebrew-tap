class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.298/tierstore-0.3.298-macos-arm64.tar.gz"
      sha256 "64338d08b387d5f2c046251bc62c63f2e2b7ecc454b9be4e3084aa35d7153916"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.298/tierstore-0.3.298-linux-aarch64.tar.gz"
      sha256 "53e6119a4a5f437f07c10f429f365d2d589eaf1e1ea23bc558e322484741cfc1"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.298/tierstore-0.3.298-linux-x86_64.tar.gz"
      sha256 "14d37bd40de4180f94731f9705e3d7f10c282e371e622e68edeaf373aa81f64e"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
