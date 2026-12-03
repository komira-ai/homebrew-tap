class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.244/tierstore-0.3.244-macos-arm64.tar.gz"
      sha256 "1da6b7781c336b8a6f56dfd4282e56882f1f1f9f3b971a07ede7d46f03865ff3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.244/tierstore-0.3.244-linux-aarch64.tar.gz"
      sha256 "9bedf15a52ad2834877a226c10ff8a5e743adab23c1143bf6b9c7a6cde6e4a86"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.244/tierstore-0.3.244-linux-x86_64.tar.gz"
      sha256 "2dfeee02d7016209a9a2e3be10f06fbde300bcb4d092ad1e0661bdbb1057a25e"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
