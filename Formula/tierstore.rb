class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.227/tierstore-0.3.227-macos-arm64.tar.gz"
      sha256 "9e08edbe09e4488d12b809f1624a4964213e39ae8c323e3894a9d54af5de0902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.227/tierstore-0.3.227-linux-aarch64.tar.gz"
      sha256 "bf725dcb86d37ecbf4820094ebb0ac747fce4e8f056e8b725ddcac4e13b694a1"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.227/tierstore-0.3.227-linux-x86_64.tar.gz"
      sha256 "ea3f3457b661482512a9730ecaf42850ed3dc925a916e10d579c8badc9cd6767"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
