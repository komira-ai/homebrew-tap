class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.278/tierstore-0.3.278-macos-arm64.tar.gz"
      sha256 "d791d7e2a31ac1f8c2bf6541327602699cd07545eb230cbde25cbada12f024f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.278/tierstore-0.3.278-linux-aarch64.tar.gz"
      sha256 "d97375fad4280f350f057a6ac1d1a3ccecb1e9ef4a5f925fa7a95e9061da7048"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.278/tierstore-0.3.278-linux-x86_64.tar.gz"
      sha256 "f3abcefb41d3a21fa4f3d93e89ead3e056b28376ebb06bf4973ce915deca4689"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
