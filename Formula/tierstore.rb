class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.301/tierstore-0.3.301-macos-arm64.tar.gz"
      sha256 "9319e1dfece4bddeed0408db451b2a57759cbcaee3ad932021b8e1e17fed5ec6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.301/tierstore-0.3.301-linux-aarch64.tar.gz"
      sha256 "4cc7343f102472e0e56be3c4c2e16c4ea0eadfe562ecff6c7df7316a1d671ebd"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.301/tierstore-0.3.301-linux-x86_64.tar.gz"
      sha256 "ecf5b47ab60a901e4c3b58f75955f993832b967689edbadde33df4df06b71939"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
