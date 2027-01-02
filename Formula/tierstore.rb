class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.326/tierstore-0.3.326-macos-arm64.tar.gz"
      sha256 "a245db64a3fec61022f8c59f005d644d4c940dd96e36b5dfb61522dca62b8325"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.326/tierstore-0.3.326-linux-aarch64.tar.gz"
      sha256 "7975e5fdca274a4b6443ac903da36b758a73bf600afdf2763e09acb4e02e8710"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.326/tierstore-0.3.326-linux-x86_64.tar.gz"
      sha256 "951cf01727b0cce95200067146d18666eee7058d87849318630035472b0d52e9"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
