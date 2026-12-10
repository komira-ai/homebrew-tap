class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.270/tierstore-0.3.270-macos-arm64.tar.gz"
      sha256 "24b9a080fe6783a5cfaf3fa3014137758855cc127ff6a1aa9dc8ecd5335b1dd7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.270/tierstore-0.3.270-linux-aarch64.tar.gz"
      sha256 "6c666ca2ca9aef4352718c658833a76547b23facd766df3c884a91a6968c9bed"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.270/tierstore-0.3.270-linux-x86_64.tar.gz"
      sha256 "9cf702b32c78b0a014d4e9a5bb0e0b934c07cd3f3dc12fd0039314b130e55d75"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
