class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.233/tierstore-0.3.233-macos-arm64.tar.gz"
      sha256 "10d7f9fa525ebb36d8fa089336521f07f6e737d449ff86b29f72952dde0ddf29"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.233/tierstore-0.3.233-linux-aarch64.tar.gz"
      sha256 "357afd9db61495be0b17ac21871c150b94a6a2df0c0e530fbba1f6f4cdc6d355"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.233/tierstore-0.3.233-linux-x86_64.tar.gz"
      sha256 "03b09404d57daa976a4b71c611aaa3112b67220787c82e800c6234de295a96d4"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
