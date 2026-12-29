class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.308/tierstore-0.3.308-macos-arm64.tar.gz"
      sha256 "6c341b8fed3809209acb81fa144ff3a09a2b03337be6e9354f913bdc146906c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.308/tierstore-0.3.308-linux-aarch64.tar.gz"
      sha256 "8a2bdbe9ac7c6850b79001a3374c51c7a915ba4af7626221bc805026b3038f58"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.308/tierstore-0.3.308-linux-x86_64.tar.gz"
      sha256 "ee1ce8bc375e3398b1efa59041e025a7c5f7b88ee9327cfb9c0f0aa341616463"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
