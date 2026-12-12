class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.282/tierstore-0.3.282-macos-arm64.tar.gz"
      sha256 "823dfdf816b79e4a8a7aa7bacebdb1c21582bcb1744b09cd3711fa99d4977918"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.282/tierstore-0.3.282-linux-aarch64.tar.gz"
      sha256 "b0401c47f3a93e964af6fed598eb9d6b47d9fe67fb1859f34f094a7c2b71f0e5"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.282/tierstore-0.3.282-linux-x86_64.tar.gz"
      sha256 "d59a6f8a9ee6947ced180a528f7c8cd5b2139a03810bc20b871dbe702fb12527"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
