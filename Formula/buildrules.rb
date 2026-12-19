class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.113/buildrules-cli-0.0.113-macos-arm64.tar.gz"
      sha256 "7d18494535f7db24d869b3a6961aaa53a25e44641ba111b000ab400d4d61cb22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.113/buildrules-cli-0.0.113-linux-aarch64.tar.gz"
      sha256 "8431e67c12ccd68446ad61223c50ae8627a3446ce6f057abfff727706c6cae4e"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.113/buildrules-cli-0.0.113-linux-x86_64.tar.gz"
      sha256 "a3dc84b440ac2b8cdbc51b206051e2c5788dcd1ae473b969635d5c86b1d73beb"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
