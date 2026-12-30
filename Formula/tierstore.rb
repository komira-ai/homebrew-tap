class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.317/tierstore-0.3.317-macos-arm64.tar.gz"
      sha256 "3d6f624998a35a59c71216ce1e93d4e9f66d3a1d568a65c151f5c8663838a7de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.317/tierstore-0.3.317-linux-aarch64.tar.gz"
      sha256 "4a5844da6964a0c48d381c379defcd44c406f5b6bf642209afbe347b8b532fcc"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.317/tierstore-0.3.317-linux-x86_64.tar.gz"
      sha256 "6eb0006f4e6fab4940669fdc343d478e4e5e63a25158319065d71fbf38b649c2"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
