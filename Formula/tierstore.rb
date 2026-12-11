class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.276/tierstore-0.3.276-macos-arm64.tar.gz"
      sha256 "e869bc32f0699f99a5e1101bd5f8fc15480419dcec33b41c0ee555f39bfd4a65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.276/tierstore-0.3.276-linux-aarch64.tar.gz"
      sha256 "759dbd29e8d99c213ac0aa435eaf0de25bc9759b24379afaa28b6dfe8631fdfb"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.276/tierstore-0.3.276-linux-x86_64.tar.gz"
      sha256 "a15461a9ab6306c0357c304b8316c00ebf32a4de96b9b0128b7c57167a535ce3"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
