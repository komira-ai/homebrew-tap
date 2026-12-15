class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.291/tierstore-0.3.291-macos-arm64.tar.gz"
      sha256 "4ab70db37bbcea7ff6f670d58843ac4f841340b8c36f9471c49301da483d6983"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.291/tierstore-0.3.291-linux-aarch64.tar.gz"
      sha256 "7ca59abe2baa0c7d00d7a3f8ecdcc4e2a70d1dd7f22ab10bfa36e87113511530"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.291/tierstore-0.3.291-linux-x86_64.tar.gz"
      sha256 "304d31c91fd222fba6893798f20bfb5052846a37a54d3f14e0bc9fb00d109bbd"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
