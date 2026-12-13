class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.287/tierstore-0.3.287-macos-arm64.tar.gz"
      sha256 "6a48b79e6daa9d12c389b786c35905b07343782f8faa769d37b999285ab5ba08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.287/tierstore-0.3.287-linux-aarch64.tar.gz"
      sha256 "378e2916c3cfeda3b7f95f1c9f2025c2579b0007263db7d2662cd5f635c5864a"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.287/tierstore-0.3.287-linux-x86_64.tar.gz"
      sha256 "1b5c81c71e64a1e04f05b7857e219674f85f78a551724b3e210b73cfdf223af0"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
