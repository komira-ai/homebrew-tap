class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.313/tierstore-0.3.313-macos-arm64.tar.gz"
      sha256 "e274c11c4cc00207c48690f231f28a01a123b9bfc9b093da78f57948531a20b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.313/tierstore-0.3.313-linux-aarch64.tar.gz"
      sha256 "61e0430d253a99eacf88b24377c2d1d88957871fcb8ea49426037a9e29dc3c3d"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.313/tierstore-0.3.313-linux-x86_64.tar.gz"
      sha256 "9651cad67f0bf206cec664ac96a7f7712dcf8d23e97722842db5b6507c9b5226"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
