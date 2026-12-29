class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.307/tierstore-0.3.307-macos-arm64.tar.gz"
      sha256 "b99513697ef87d78fdad49ac956b0e790d2b00ba7065c4dc1388c04e7356911b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.307/tierstore-0.3.307-linux-aarch64.tar.gz"
      sha256 "dc11dad9d055d4d158e949bd3251ff99fc5b45192372c19d8f86e852e511255d"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.307/tierstore-0.3.307-linux-x86_64.tar.gz"
      sha256 "24d15426f218552f85862c42b075fd4a9ed3e25c0adf46c1a7f948a234f44df9"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
