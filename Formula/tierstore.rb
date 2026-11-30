class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.221/tierstore-0.3.221-macos-arm64.tar.gz"
      sha256 "bd7376d5f8abedc4bf7580a4d75464ee679fdb962e6f635d99d18e124eab49be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.221/tierstore-0.3.221-linux-aarch64.tar.gz"
      sha256 "57184dcbd0358e7e722cef9c57e34658875d0ae1927bc8efa9fc5854ed20d49d"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.221/tierstore-0.3.221-linux-x86_64.tar.gz"
      sha256 "bf3b1d32080a8dc3c920701715752ae0b72f7f4d953b8e47857dbfb7cfa64d3e"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
