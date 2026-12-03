class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.240/tierstore-0.3.240-macos-arm64.tar.gz"
      sha256 "b3ae2887f7074621c7ab97ca3cf708be74ee1b27f0f99f8202f0ea721eb95cda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.240/tierstore-0.3.240-linux-aarch64.tar.gz"
      sha256 "aa71623bf59fbd0b6a10d9a9b8f4b6286af78ede9b9c45aae40af884071c8ace"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.240/tierstore-0.3.240-linux-x86_64.tar.gz"
      sha256 "c78988b4f62ad0d33daad792980a0035008422056d4f5de0e1df4dc160b19207"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
