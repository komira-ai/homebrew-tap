class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.217/tierstore-0.3.217-macos-arm64.tar.gz"
      sha256 "cbb9e5515da1b8f53f1bc695ba37b4bd7c3cddf294e692004dc5095ee8042449"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.217/tierstore-0.3.217-linux-aarch64.tar.gz"
      sha256 "a4880438584bbfeaca72e2f70849cad8a4d3ae219bb53be16284219edaee95da"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.217/tierstore-0.3.217-linux-x86_64.tar.gz"
      sha256 "a123c755d8c4edd9815b6b1a23bbf138dcb81a24010cbcd91e718a5c0c7d7cb5"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
