class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.322/tierstore-0.3.322-macos-arm64.tar.gz"
      sha256 "83253830e64b296b8b6cc1f8a96feb3f590f945641a3d68546879795014c5790"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.322/tierstore-0.3.322-linux-aarch64.tar.gz"
      sha256 "a8e5b979b02daa7623594d2f65b95cb56645f7654b610a5c65eb03ce48b8db22"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.322/tierstore-0.3.322-linux-x86_64.tar.gz"
      sha256 "a98231f6026410cbac330f998b0186cde1b54e44cf837c17cb91c78b5db811d0"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
