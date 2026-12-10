class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.267/tierstore-0.3.267-macos-arm64.tar.gz"
      sha256 "656919b461b5aa62fccb9116c38e3abb751f8f10a47fad8e492807c29cb0429a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.267/tierstore-0.3.267-linux-aarch64.tar.gz"
      sha256 "c4388beeda86c103b74824c006ddde8ad0364c64447fd592bf44ae3eba9b975e"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.267/tierstore-0.3.267-linux-x86_64.tar.gz"
      sha256 "f1501e299c8071649255b271275db7f21e6357f77a9c7d6dc7458fd608a7154d"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
