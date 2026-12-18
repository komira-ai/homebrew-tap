class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.293/tierstore-0.3.293-macos-arm64.tar.gz"
      sha256 "074558ceda7405f283e40edfeeeef36c96f211a6e4a06af015f27abf11f8280e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.293/tierstore-0.3.293-linux-aarch64.tar.gz"
      sha256 "cd6a96e239c001168af506e97b3c07bc24f3eef7fac35b00366d3c794d7d9d63"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.293/tierstore-0.3.293-linux-x86_64.tar.gz"
      sha256 "faf4fb191e389dba40db1c3d47aec210b1613ebcf07d872a3f1e7ba81f55d187"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
