class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.273/tierstore-0.3.273-macos-arm64.tar.gz"
      sha256 "4d682ffd9296c272b56dc6714ee1c50edc08ef8c8fcd456834354196a496ef0b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.273/tierstore-0.3.273-linux-aarch64.tar.gz"
      sha256 "b7dd0062ca4682d8ef9dfb79f725255830d5d83a45c2765ffc83d84edb3ae33b"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.273/tierstore-0.3.273-linux-x86_64.tar.gz"
      sha256 "7c473d38f1d6f111dc632d0c1350ae7ea0abde061321c978b09334e682fd3b01"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
