class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.230/tierstore-0.3.230-macos-arm64.tar.gz"
      sha256 "c867a8233e3076b85116a46735b047dcc22b9b5d549241791b52f499fab3775d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.230/tierstore-0.3.230-linux-aarch64.tar.gz"
      sha256 "b89e78787a0efcc6f8c3ad08bee824b55730e2ddad19a2f94088054b2118881f"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.230/tierstore-0.3.230-linux-x86_64.tar.gz"
      sha256 "60107ac6af12363184516c7ba6944ef172a742104c15e138ec14bc6b620903b2"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
