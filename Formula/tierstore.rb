class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.231/tierstore-0.3.231-macos-arm64.tar.gz"
      sha256 "a85302b53f72a72fd0ee36e0972b8d71d3e33e3141e9fde33d64813d7733411b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.231/tierstore-0.3.231-linux-aarch64.tar.gz"
      sha256 "570eacf58bd0644aa138d592918d1d0e81faa62b93002d5314012dbc26accb59"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.231/tierstore-0.3.231-linux-x86_64.tar.gz"
      sha256 "23ddc8333223df60dc04c4d6391141815b9a49c8328702f7336f3ad6a6598371"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
