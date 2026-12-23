class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.294/tierstore-0.3.294-macos-arm64.tar.gz"
      sha256 "6ba5b50eaac97ec607d25e1cdac07856ad6246e9f23ac520cb71b26c08ebd109"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.294/tierstore-0.3.294-linux-aarch64.tar.gz"
      sha256 "58421120626365c57f6f2df56ed37ab08861d18b6df9e6d9e1603dd3fe0b46a4"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.294/tierstore-0.3.294-linux-x86_64.tar.gz"
      sha256 "1f3fdf3bba77aed485d9f90557704c9b2cdd123a75d4d962e8d26489636dd378"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
