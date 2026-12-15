class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.290/tierstore-0.3.290-macos-arm64.tar.gz"
      sha256 "f49ff4011539d7a066970083239008ca3bf3cbf26ef16d92eb309ba6ff78a65b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.290/tierstore-0.3.290-linux-aarch64.tar.gz"
      sha256 "fac43c94b8b043f726f97286e6a694bee51f08921b84a30d649ea6797e70b5d5"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.290/tierstore-0.3.290-linux-x86_64.tar.gz"
      sha256 "59586b6f163c00e4a91957cb63bc918df575d21ded4e92eb12690c464a2235a2"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
