class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.324/tierstore-0.3.324-macos-arm64.tar.gz"
      sha256 "138ce92d178563f077903b6150a5b1ef6c040e4b9bce5733b2c6dd7996a23a9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.324/tierstore-0.3.324-linux-aarch64.tar.gz"
      sha256 "9da292db57b03a0b31c32211dfd4921eb1ca3a72fd0e4b452e29fd3773684598"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.324/tierstore-0.3.324-linux-x86_64.tar.gz"
      sha256 "6941acb42527ff6396ce200e367e24cd9471178c7cb9635b5e7f4a62a5de0f35"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
