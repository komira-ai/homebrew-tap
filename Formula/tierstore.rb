class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.304/tierstore-0.3.304-macos-arm64.tar.gz"
      sha256 "94ccab414d0d0d122e3eed709124f46c25a1b56ebfc205fe0019d99bf0bbc302"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.304/tierstore-0.3.304-linux-aarch64.tar.gz"
      sha256 "e6838c776328fa9f517de3fc9c10521527c4eee3789e8343ae97a57decf0552e"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.304/tierstore-0.3.304-linux-x86_64.tar.gz"
      sha256 "ee6729485a17b776835b5c6f55c295f9004185a24226703a82366305e08cd588"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
