class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.236/tierstore-0.3.236-macos-arm64.tar.gz"
      sha256 "8099e9a765ac08dff9baea42002732de8e74b0dab7c4c073938a80eca84e0153"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.236/tierstore-0.3.236-linux-aarch64.tar.gz"
      sha256 "0ad4f330884f9e7f62a3c8af32b2f9aff61372dcf8b596b2be5f73ce7b4e61e2"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.236/tierstore-0.3.236-linux-x86_64.tar.gz"
      sha256 "074f72d777f4f7f17781a78939c6dc21a0c2c42b6107465a634d8f7ca7d427fb"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
