class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.285/tierstore-0.3.285-macos-arm64.tar.gz"
      sha256 "1db52c96c8176a1ff7dae09f01e1d867c6c9efaf9ccbf2f064a196ba19106763"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.285/tierstore-0.3.285-linux-aarch64.tar.gz"
      sha256 "7c946c519510f9f686de4ffe91cc6453be943e34234ed842ae3f13e998b03d18"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.285/tierstore-0.3.285-linux-x86_64.tar.gz"
      sha256 "391fe4480911c58db2bb9ad6ea192a851c46c4f3d4685be282aebce2956d6588"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
