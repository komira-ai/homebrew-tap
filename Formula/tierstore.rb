class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.315/tierstore-0.3.315-macos-arm64.tar.gz"
      sha256 "a7ca48187509834a1d0fe7b851a5a1b29feb889b0e80271932987b2c1b807be7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.315/tierstore-0.3.315-linux-aarch64.tar.gz"
      sha256 "de9b27501cc5778c1f3ebae1a0e22f1010d79aa8b59593c786d432c127066e43"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.315/tierstore-0.3.315-linux-x86_64.tar.gz"
      sha256 "ab91c72352c94346b64100ebe7fc8c1cabe88d12868b963ad0114498d695c4c5"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
