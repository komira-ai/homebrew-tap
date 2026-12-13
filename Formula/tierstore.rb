class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.286/tierstore-0.3.286-macos-arm64.tar.gz"
      sha256 "a04a72ee7609aa088ea91adaf18a05d49834f804da5a23841dc936c8bd873115"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.286/tierstore-0.3.286-linux-aarch64.tar.gz"
      sha256 "f2cc5b27e71a8423fa67f1fdd14578fedd3c36358e8a861bb7a0a5b2b0a41e2b"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.286/tierstore-0.3.286-linux-x86_64.tar.gz"
      sha256 "1e337430c19bfba3e71512c16873fae9272c0133074b29118488a9c6cd659212"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
