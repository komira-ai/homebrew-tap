class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.90/buildrules-cli-0.0.90-macos-arm64.tar.gz"
      sha256 "bb36ecea55c1c73ef4f1a6e44823a9ef4310914246ed12f1a5d7d8677728532f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.90/buildrules-cli-0.0.90-linux-aarch64.tar.gz"
      sha256 "e3e50bd9285a8a9af737dcec93517b21b81eadb962acda6dc9bd82e05f44d3f9"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.90/buildrules-cli-0.0.90-linux-x86_64.tar.gz"
      sha256 "0c8e2098c37fc832787b2f96111329d85ccc631a8aec70abbd313abcd65f4063"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
