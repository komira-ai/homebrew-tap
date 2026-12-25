class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.299/tierstore-0.3.299-macos-arm64.tar.gz"
      sha256 "4bd730aa70a4436b69bb3bf1c969622a41f8542bc1e126dd47c79b1cfaf3a27d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.299/tierstore-0.3.299-linux-aarch64.tar.gz"
      sha256 "47b46496046fb1a758654fc6abb3ff602bf5181a30f798b157536592b2638ca8"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.299/tierstore-0.3.299-linux-x86_64.tar.gz"
      sha256 "21da79264a86b5c7d96e0f667a8b92d4cab6e1d0ff93a6346903425160ee77be"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
