class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.280/tierstore-0.3.280-macos-arm64.tar.gz"
      sha256 "e62f48b59b2ce4c6f3b039b9e6427f12344893c467d4ccf890e40899d425e04c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.280/tierstore-0.3.280-linux-aarch64.tar.gz"
      sha256 "73dc15a5ffdb79d96e38cad40258933fd6a9852d38c0516691dcb8ae27855997"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.280/tierstore-0.3.280-linux-x86_64.tar.gz"
      sha256 "7e82fbac5caecd956d5cdc4cd3bb16c585e061ae84deb60a71cc92b52c59921c"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
