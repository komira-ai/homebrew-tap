class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.232/tierstore-0.3.232-macos-arm64.tar.gz"
      sha256 "910f6b82c6e12f62fda6dbfeb67e741b78cc89470567164ca8ebbf1153be7e74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.232/tierstore-0.3.232-linux-aarch64.tar.gz"
      sha256 "ee91366ca1cd674ad69036e6cda4b8a6933c9478a7e7c2c2c2b7b7333897af6c"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.232/tierstore-0.3.232-linux-x86_64.tar.gz"
      sha256 "031ca51b582d1458a72f9cbfe3f014de6b7852141c125b9e40a96a35d7053c9a"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
