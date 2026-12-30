class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.323/tierstore-0.3.323-macos-arm64.tar.gz"
      sha256 "f587f31fd1d87a84a9f65ed478aa56395e54f878b1b9a605d8cd4746ea473c79"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.323/tierstore-0.3.323-linux-aarch64.tar.gz"
      sha256 "2392198f4d6fdefee2ce1a10e8d7450357457ada3e5bddf7cbb84d6063c7efd7"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.323/tierstore-0.3.323-linux-x86_64.tar.gz"
      sha256 "e2353c317b333a25ad39be4509a15d46f9f663bee1e398725c207bb39c288b92"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
