class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.303/tierstore-0.3.303-macos-arm64.tar.gz"
      sha256 "a6c6b2a139ddb10dfb43cf778fbe22a64f4a357960e2f4d5872b16120ece5e44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.303/tierstore-0.3.303-linux-aarch64.tar.gz"
      sha256 "a3d7733695199e475ce4ce11632f5109ac6a736ebbb03bfc8c9a30205d975a13"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.303/tierstore-0.3.303-linux-x86_64.tar.gz"
      sha256 "06dcbed7f0a987e0aaae1d5af9187bdd48314136f0a7c3c4d80ff3f1f285340c"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
