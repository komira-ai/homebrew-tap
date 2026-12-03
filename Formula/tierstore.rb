class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.242/tierstore-0.3.242-macos-arm64.tar.gz"
      sha256 "6222253aa11281599ae0ca2122aebba6c9639f098955de2b3be2d9a35b6e665b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.242/tierstore-0.3.242-linux-aarch64.tar.gz"
      sha256 "f5711f5057eb0ad4b2893fdce7531d6e11b4d23d9a653d4b64dce47e1ece4438"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.242/tierstore-0.3.242-linux-x86_64.tar.gz"
      sha256 "a63e9bcb42f08e6bece1df25ef9cb058011df51cd8f7d9f9f4fc8553996391e6"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
