class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.325/tierstore-0.3.325-macos-arm64.tar.gz"
      sha256 "df656ec9fa6251f394055dab2a0c8de332286cd62090f1340365b593c3ccf946"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.325/tierstore-0.3.325-linux-aarch64.tar.gz"
      sha256 "9b403b1df779534ff0d8e2d45d07b252fffa6ac48acc99ec5b60f741870f5a3d"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.325/tierstore-0.3.325-linux-x86_64.tar.gz"
      sha256 "b86022f95fe1fc2105b6b012592653791872c47d5a6b27a590cf1e36e80d6e50"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
