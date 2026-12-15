class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.289/tierstore-0.3.289-macos-arm64.tar.gz"
      sha256 "45fd7ee64864d9955f3db4b9e5e528c96d9b9337ea867f13e6c2ca5706b94d86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.289/tierstore-0.3.289-linux-aarch64.tar.gz"
      sha256 "d5455e53561737a27a838626d37c8d62b8e56fb477fe1c0a87ac7436c7cdf521"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.289/tierstore-0.3.289-linux-x86_64.tar.gz"
      sha256 "cf987d7c47ec4bb5a6b99fd362cf60609f2fff8f9c292530be105f4d8644cbe1"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
