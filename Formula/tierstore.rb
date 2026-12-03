class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.243/tierstore-0.3.243-macos-arm64.tar.gz"
      sha256 "a3aa0030e006d34dabf84a80ed3fe216db03591361863cf780fa7c134a9a0cf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.243/tierstore-0.3.243-linux-aarch64.tar.gz"
      sha256 "dc19a2e4ff0e354a23723ea7deb384d0eec625e83157611540050829ccbadf30"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.243/tierstore-0.3.243-linux-x86_64.tar.gz"
      sha256 "4def7d3ef5f61934c5715290e0346e2083a4e9be04a9b61d6c40c0f6db14acee"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
