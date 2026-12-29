class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.309/tierstore-0.3.309-macos-arm64.tar.gz"
      sha256 "8d607a78ed9729f86b83d2a83befb1b4a965ba377618ffc24c7c4a4822ca139b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.309/tierstore-0.3.309-linux-aarch64.tar.gz"
      sha256 "8f46429c876804ca6d68771212a472e172e772bde15376d2c84b55dd37d71f47"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.309/tierstore-0.3.309-linux-x86_64.tar.gz"
      sha256 "335a9084e1755028f066ba3f594bd546c81a3c51f741821aa8e16469945de1db"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
