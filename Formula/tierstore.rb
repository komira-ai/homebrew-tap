class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.281/tierstore-0.3.281-macos-arm64.tar.gz"
      sha256 "ae95407ac9611c2e3828a6299599ccec28c0ae83060c9d6097ac6043e384a897"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.281/tierstore-0.3.281-linux-aarch64.tar.gz"
      sha256 "7c7b74ae74aaf6bfd0862b843ef0544e90e24ddcf526760878998eb8bfa22e2f"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.281/tierstore-0.3.281-linux-x86_64.tar.gz"
      sha256 "dd8e9cc194e71cb831c9346271610c9be2bb4e0dc61a8f25baef20d6d2f6b094"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
