class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.269/tierstore-0.3.269-macos-arm64.tar.gz"
      sha256 "3809f089d2dfe6fa6aa983f9b67e439b11826d48c15df57b01b0d70e418dad5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.269/tierstore-0.3.269-linux-aarch64.tar.gz"
      sha256 "79e278169fd969819d16c17f68cce4549c194633d2a948d9740c9784c6529324"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.269/tierstore-0.3.269-linux-x86_64.tar.gz"
      sha256 "f58adc13b407e56d7f4a2ddbeeb47dc2a0705b73b8ae964055af1a05e96c8878"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
