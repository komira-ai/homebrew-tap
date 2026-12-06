class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.245/tierstore-0.3.245-macos-arm64.tar.gz"
      sha256 "ffc5828c2a7e7e5c32492a2347693bd6017fcee2c7a0f3b0120e28ec38808a7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.245/tierstore-0.3.245-linux-aarch64.tar.gz"
      sha256 "68288807f670e04650f83d0469f6ecafc1f57384588d94c9c2046ba259653e8f"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.245/tierstore-0.3.245-linux-x86_64.tar.gz"
      sha256 "ce073fcadd89148ddf776ced1409802bc41a6640f86b365666e3bf166b1db0eb"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
