class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.277/tierstore-0.3.277-macos-arm64.tar.gz"
      sha256 "909560b3d9c315f7ff012ca531e3f30809fb4b23644f46271619c2c8ebdbfbb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.277/tierstore-0.3.277-linux-aarch64.tar.gz"
      sha256 "2fee527a16e2777119c3edff39e396982b6c8ccd88aee220d729a588d0ee9e68"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.277/tierstore-0.3.277-linux-x86_64.tar.gz"
      sha256 "202faf8805729e75faa8ae2de00cd6f61efa795247ee81d2470326889e0b571e"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
