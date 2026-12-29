class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.310/tierstore-0.3.310-macos-arm64.tar.gz"
      sha256 "04d8a8e02ee790e6c5a96030e646da3ff7fb508e29b5cb83f63f1e0145c6dca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.310/tierstore-0.3.310-linux-aarch64.tar.gz"
      sha256 "ed81d6ec22389334e22e7aa5593f9f1127a6ce9463777822de356b5284737fa3"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.310/tierstore-0.3.310-linux-x86_64.tar.gz"
      sha256 "e59e933cc83d8eaff2177b4ab5d42c657e8cb7240d888a8b324f2fffcf928af9"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
