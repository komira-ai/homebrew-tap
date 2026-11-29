class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.219/tierstore-0.3.219-macos-arm64.tar.gz"
      sha256 "c45ac6653585707aac96f454e835329c274b81d6943bff26595fe3ded71f8b48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.219/tierstore-0.3.219-linux-aarch64.tar.gz"
      sha256 "f9e8adceb1ec3638536dad179f0228da55795c612f4d59f28c0c04dccf5cb310"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.219/tierstore-0.3.219-linux-x86_64.tar.gz"
      sha256 "6552a268ff54d74b341b4372c28bb2474e892dd8ae3cc7bb089f11da594f997c"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
