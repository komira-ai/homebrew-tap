class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.220/tierstore-0.3.220-macos-arm64.tar.gz"
      sha256 "24a49ff93848d8bb3c6e1376b79ba9ea4f7f5bd13a76ba971bcc9e982d1bc6d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.220/tierstore-0.3.220-linux-aarch64.tar.gz"
      sha256 "e05ba6487740b0fca914e7bcc168613bafbb4b29c2cc3b6ec8552f28c13d7804"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.220/tierstore-0.3.220-linux-x86_64.tar.gz"
      sha256 "1f6659fb3002df5bec7a39122a466d8c2699ba0ee1f3038519a70f806ccbdab2"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
