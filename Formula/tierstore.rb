class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.218/tierstore-0.3.218-macos-arm64.tar.gz"
      sha256 "cc7c077eea42e2750e5d14e0475c9c0027ee6aade8f7df94888ee7bb215bdde6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.218/tierstore-0.3.218-linux-aarch64.tar.gz"
      sha256 "357ce4d7bbd516b70c62ef415f2ac0396c6904c7dac96b800da136c48eff7713"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.218/tierstore-0.3.218-linux-x86_64.tar.gz"
      sha256 "5fabfb80a026531665a23eafeaa2effb915b1f1f2d7ae3ae447f98ebd063466d"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
