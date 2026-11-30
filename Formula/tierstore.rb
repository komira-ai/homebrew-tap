class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.225/tierstore-0.3.225-macos-arm64.tar.gz"
      sha256 "1bbb948b960ba7efe35a1e8276251600d35a599ceba4d098626ac60a5bb22fa9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.225/tierstore-0.3.225-linux-aarch64.tar.gz"
      sha256 "c22cad316b6b1a7ac07736e2667457210c5b1e94cfc627c4178f9e505869cf12"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.225/tierstore-0.3.225-linux-x86_64.tar.gz"
      sha256 "4f39fa2fe5aff07ffdbdaece831099e50b1d3b97fedf733c97767b6287ce3984"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
