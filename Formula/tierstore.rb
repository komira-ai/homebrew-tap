class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.327/tierstore-0.3.327-macos-arm64.tar.gz"
      sha256 "09c47d0f4345236003445b5d8f9e113b6f3717e3ec7d843a3c94005e6e2ebefe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.327/tierstore-0.3.327-linux-aarch64.tar.gz"
      sha256 "77522b219aeaf3c22efe7388e865131305f449e000cbcc1686425ecfc7a71026"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.327/tierstore-0.3.327-linux-x86_64.tar.gz"
      sha256 "dd28df5a71dfe0a19e9ed205d9476c995fd8e2f2463500afa01489295e825304"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
