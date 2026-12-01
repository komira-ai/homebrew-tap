class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.229/tierstore-0.3.229-macos-arm64.tar.gz"
      sha256 "f81b0f3bbdbca953a4dd82be81e3c2bf8aca7396218901bfc8f7a67ff68b80db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.229/tierstore-0.3.229-linux-aarch64.tar.gz"
      sha256 "70eb8cd05a9a73681335e5e16a2f1cb0edd4bcb613a2875c19bc45ac1a2de268"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.229/tierstore-0.3.229-linux-x86_64.tar.gz"
      sha256 "57c9e352c121513bccd39d95f96c950081ab2c99568ed8491d7a5b7adb5a0ec3"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
