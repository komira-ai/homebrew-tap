class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.239/tierstore-0.3.239-macos-arm64.tar.gz"
      sha256 "142272bd9076c98aacbbe8ed43decfac51d077fe219da21228bc64a8777c6cf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.239/tierstore-0.3.239-linux-aarch64.tar.gz"
      sha256 "c526a39ef3aca413e3ef6705c6628b8680905ea6f05b21eaa51ff3bc382c9966"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.239/tierstore-0.3.239-linux-x86_64.tar.gz"
      sha256 "6b5b5b8eb51c4a6b79344e397d82ec090f787ac70e8be9c9429b617af78d8029"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
