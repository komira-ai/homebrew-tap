class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.314/tierstore-0.3.314-macos-arm64.tar.gz"
      sha256 "dd4aab9cf5c4f99143647bf2cad1a8ccdbbd9c102aafea786c10284fc341d093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.314/tierstore-0.3.314-linux-aarch64.tar.gz"
      sha256 "2ce887f252cf948d2aaa04968ca05c95701a131cc1bd7044b82694cb9c3e9b4f"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.314/tierstore-0.3.314-linux-x86_64.tar.gz"
      sha256 "e3532b77bb1aa9a5a088b13c1bb2956088750235e51b8da755d9bbdbe851be27"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
