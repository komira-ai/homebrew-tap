class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.223/tierstore-0.3.223-macos-arm64.tar.gz"
      sha256 "a5e8c35b47af4836f4bd4e29c2e65a3d86e568b4c5664716e85e759aea1ae0b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.223/tierstore-0.3.223-linux-aarch64.tar.gz"
      sha256 "c43114aa4211b552d0bb62f5a4544a4f01632b40e67fc4448f695eca9201f740"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.223/tierstore-0.3.223-linux-x86_64.tar.gz"
      sha256 "57ca31f77975ed4add16345166db6d03e1a67eafbf0c9c239106820c05721301"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
