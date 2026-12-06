class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.247/tierstore-0.3.247-macos-arm64.tar.gz"
      sha256 "5823614b401eca5c46549bd29179aad94877d03174e3dde4222577cc04e4db57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.247/tierstore-0.3.247-linux-aarch64.tar.gz"
      sha256 "ec5c16e61ad4322ae77f8909137c5fde3a68174eff39ddac58911e22cdd38ff5"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.247/tierstore-0.3.247-linux-x86_64.tar.gz"
      sha256 "b0c1edeaa2ff9f055269abde6bc28002ecf6c96a7fbfc1f77571854a2c406546"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
