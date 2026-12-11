class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.274/tierstore-0.3.274-macos-arm64.tar.gz"
      sha256 "771ec0970de809411e6527553f76450768808b3bad600e7470f2ea1a89329640"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.274/tierstore-0.3.274-linux-aarch64.tar.gz"
      sha256 "60bffbf879f77f7c20d75969d46e3e397b6710f0bea99b2850714f75ffd710ca"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.274/tierstore-0.3.274-linux-x86_64.tar.gz"
      sha256 "50a6d82206e6a727503919db92669014eba451cc1070377b25dcdc48487b07a5"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
