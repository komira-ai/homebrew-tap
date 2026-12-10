class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.268/tierstore-0.3.268-macos-arm64.tar.gz"
      sha256 "b37b2354c257a71a1f54635c3841432442098979998cc026958d669ca9776e70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.268/tierstore-0.3.268-linux-aarch64.tar.gz"
      sha256 "7d5f185e098cbf53fd455422c2859351c9fefa27baf7f159c1005fad455bbd66"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.268/tierstore-0.3.268-linux-x86_64.tar.gz"
      sha256 "e8a29aa923553ca747ad1865dbbfb343ffe3b6359f2571e2cfa211a21ed6487b"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
