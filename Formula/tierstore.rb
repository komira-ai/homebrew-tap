class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.241/tierstore-0.3.241-macos-arm64.tar.gz"
      sha256 "4bdc0090497c7059f2d8ae2a3d0aa113eaa085e05f60b534cf690d15e18514cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.241/tierstore-0.3.241-linux-aarch64.tar.gz"
      sha256 "4d18d1bd74b21900a679cdb9523b7a0c5fffa037c0c267af48be0d746ff113ff"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.241/tierstore-0.3.241-linux-x86_64.tar.gz"
      sha256 "4b4e7af42bb0dfccb80ff92e25e2b3bf783763b297b806928afcf84cb07b89fa"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
