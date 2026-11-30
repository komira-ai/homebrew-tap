class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.224/tierstore-0.3.224-macos-arm64.tar.gz"
      sha256 "d5fc3f0d7ac146f17fc61b446d956c589ced1951c4006eb13ecd3d8b672b6ee2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.224/tierstore-0.3.224-linux-aarch64.tar.gz"
      sha256 "580a953cb8318c5ca19773eb9af593b4f01187aad1076d2b42cb0f895f9e9905"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.224/tierstore-0.3.224-linux-x86_64.tar.gz"
      sha256 "4f3c2b959957e4a9d3894fbb362c872be7a397893c8b9ffa17019c95d499ce19"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
