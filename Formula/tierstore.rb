class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.271/tierstore-0.3.271-macos-arm64.tar.gz"
      sha256 "0adeba98eca4c57d3a08b64bc1ce111162ecae4ac51e8a868768d2d617a88d5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.271/tierstore-0.3.271-linux-aarch64.tar.gz"
      sha256 "e5bd612f4d522326e1a63a634c2e7c08a7ab879552363a5c456fa0718465a995"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.271/tierstore-0.3.271-linux-x86_64.tar.gz"
      sha256 "a5b40cd87f7daac84d27784f4c956e335d768099bafbfb22575a7c9f88980864"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
