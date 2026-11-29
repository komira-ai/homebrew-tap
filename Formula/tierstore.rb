class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.216/tierstore-0.3.216-macos-arm64.tar.gz"
      sha256 "b795f8c2563c472988c697b30205ef7ee976518acc62ef0630f81d82369063f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.216/tierstore-0.3.216-linux-aarch64.tar.gz"
      sha256 "bdd6c0457e6e077586c1c68599035101b708e1290187f8c738eaa0cb57d6b472"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.216/tierstore-0.3.216-linux-x86_64.tar.gz"
      sha256 "9ad4174a1b1d8e37d2a55b79c3dca110aa9f1e396290f6b8f951ce5df5d55e17"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
