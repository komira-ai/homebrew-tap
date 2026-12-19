class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.111/buildrules-cli-0.0.111-macos-arm64.tar.gz"
      sha256 "ef9dfbe4a1304e5914f176704ff23327b8196114fdf037f7a07d06ae7d8e09b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.111/buildrules-cli-0.0.111-linux-aarch64.tar.gz"
      sha256 "8ac39c714107b1c6315523a7dd79072de522588db16a32a1cb6557400e7ca335"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.111/buildrules-cli-0.0.111-linux-x86_64.tar.gz"
      sha256 "205e053a2c0a68c455d7e7365b28a74b2dc1870c75f121a47470d87752a348fc"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
