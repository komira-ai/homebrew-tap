class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.266/tierstore-0.3.266-macos-arm64.tar.gz"
      sha256 "1e779b79bc903ee02fac00e9cc413c0f2305fb7e05f1c91a943b349eec958f00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.266/tierstore-0.3.266-linux-aarch64.tar.gz"
      sha256 "17dc96864b68b8af14005eabc6d09ec436442625d24de3fd53728875d5302d97"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.266/tierstore-0.3.266-linux-x86_64.tar.gz"
      sha256 "33a27a7929f6e58c0848e7b82f777512dbe02cba78b796f93faa34d6301bbeb5"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
