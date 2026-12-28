class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.302/tierstore-0.3.302-macos-arm64.tar.gz"
      sha256 "1470a531768202c3b75b1d9bac9af109d4340c2023b6c655f91e742d345764a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.302/tierstore-0.3.302-linux-aarch64.tar.gz"
      sha256 "194f3f619493c8ac327f0966b155b5f64b65a25750065c1b723fed8673f39307"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.302/tierstore-0.3.302-linux-x86_64.tar.gz"
      sha256 "e8c2e47349013bfaadc422d92d1d83e7c410484d03ae4575c9626b5385acf17f"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
