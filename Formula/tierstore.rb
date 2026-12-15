class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.288/tierstore-0.3.288-macos-arm64.tar.gz"
      sha256 "d316444fa4aea2594f60ab10a584c9f23b9265b562e00a3bd474eed377b116dc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.288/tierstore-0.3.288-linux-aarch64.tar.gz"
      sha256 "4a8a488b8af15e726fd1617f6d47b855ec3f172f5ddfe829ad55df6762ddbacb"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.288/tierstore-0.3.288-linux-x86_64.tar.gz"
      sha256 "0b0797ffa0092819114ebe197ecf13d0050772f25701fe89c4c2ecd4dc6fb6c0"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
