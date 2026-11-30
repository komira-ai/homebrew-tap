class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.226/tierstore-0.3.226-macos-arm64.tar.gz"
      sha256 "ce1a9584ebb9cdc0fac8c22a7591853032efc9f6f71d6d8ff1b22ea3018e7300"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.226/tierstore-0.3.226-linux-aarch64.tar.gz"
      sha256 "80a16b2643b89e8952a58507c400ee5afa346e49abbbd70e597f1b2362d3a35a"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.226/tierstore-0.3.226-linux-x86_64.tar.gz"
      sha256 "eae316f355451df94bc86334032a912c56c53d714be0c2bd4cd90cd1faad6a45"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
