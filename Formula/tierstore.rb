class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.295/tierstore-0.3.295-macos-arm64.tar.gz"
      sha256 "b6d5aa98935b79002d42449414e83109bdd2f30a9a35caf1d863dde9f83e4622"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.295/tierstore-0.3.295-linux-aarch64.tar.gz"
      sha256 "fd5d71afa1c4f6aaae73992a57b2a28fdf6160c5b527c7d198c661267d0c50d3"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.295/tierstore-0.3.295-linux-x86_64.tar.gz"
      sha256 "9dcac0cb9188fe7176b783236218336ed78fb45910e22b0b9b479fbf776e4b67"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
