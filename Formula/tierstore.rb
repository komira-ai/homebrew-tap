class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.235/tierstore-0.3.235-macos-arm64.tar.gz"
      sha256 "3e1fec66a4897d1b27f59ceb64f33499214590fc1fb974821850cd561f9203aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.235/tierstore-0.3.235-linux-aarch64.tar.gz"
      sha256 "d26f0b20ddf5419590c2ab2fb979a276cd6827cd13ade27e00e8387725403206"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.235/tierstore-0.3.235-linux-x86_64.tar.gz"
      sha256 "369976be2629428d37353fc6a2e268ec5c0d4b254c89b46d01ce79532964e6ff"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
