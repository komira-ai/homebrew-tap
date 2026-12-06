class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.248/tierstore-0.3.248-macos-arm64.tar.gz"
      sha256 "d934792fcb7e2b8828c4e1fba6320299f22ca2551f370eeaae71f3245613f872"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.248/tierstore-0.3.248-linux-aarch64.tar.gz"
      sha256 "0c1c5eb8c4377f33c61f35839e7757dc2839c7aa988044989102bff950883c17"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.248/tierstore-0.3.248-linux-x86_64.tar.gz"
      sha256 "7640a27a314e6d4946b21c00105d3e5ad29a2363a020a3f46d0d82e46919d236"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
