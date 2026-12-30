class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.316/tierstore-0.3.316-macos-arm64.tar.gz"
      sha256 "9dce5a5721d9a4fb96ba476b0f8cc4ab30bc1010ec9bb8dfd9ed782cdbe71437"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.316/tierstore-0.3.316-linux-aarch64.tar.gz"
      sha256 "5359d7416fd9048c34486247bf6d6efc9ddeec1eee79fc23c60ccc41f97aa001"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.316/tierstore-0.3.316-linux-x86_64.tar.gz"
      sha256 "0ccb043cb0e348d302fb5374d3f65e51c5f9e524c71a8286a06308d2cc1a5426"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
