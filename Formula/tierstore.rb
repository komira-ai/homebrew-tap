class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.319/tierstore-0.3.319-macos-arm64.tar.gz"
      sha256 "0ed2ca79b11286fdec2da7e4b01a2bfb065b059ab0125f85c3906218ac6658b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.319/tierstore-0.3.319-linux-aarch64.tar.gz"
      sha256 "71a0556222b2f5fd9b947ebb499d7aac0636605d5de14eb6e9a929c4bab1b6f5"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.319/tierstore-0.3.319-linux-x86_64.tar.gz"
      sha256 "f20e9787860feca05d10b5f3348d6e78c8c9c66da9af4e1fbaa1c25927c40355"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
