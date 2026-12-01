class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.228/tierstore-0.3.228-macos-arm64.tar.gz"
      sha256 "41c8a379e833d6745913a2d41078f0d837099637af26635186309beaa9ddca8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.228/tierstore-0.3.228-linux-aarch64.tar.gz"
      sha256 "db6415f0ef3e98309815495e49b2f4e0116697e4db7d6a7313255b6f071a6e14"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.228/tierstore-0.3.228-linux-x86_64.tar.gz"
      sha256 "6827ba31e8858c08d0e4c9e63690ed2f5b26d983d0ac1b7680d19596c8f1ddd2"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
