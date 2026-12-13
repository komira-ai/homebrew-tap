class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.283/tierstore-0.3.283-macos-arm64.tar.gz"
      sha256 "18e0bf3fd37fe82f9ce64e9dc722260b4d5e885246ead33325428705501073e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.283/tierstore-0.3.283-linux-aarch64.tar.gz"
      sha256 "b7ae064e45c1c59d11d4043838e2482dc759d2d97f5169c46482c24207c6e12e"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.283/tierstore-0.3.283-linux-x86_64.tar.gz"
      sha256 "0b67a1a55dffbbe7793d99577642ebc7d903081a5e093c958f167fddf8d5869f"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
