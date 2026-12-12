class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.98/buildrules-cli-0.0.98-macos-arm64.tar.gz"
      sha256 "e61105405e4920d3e10163555e4cda7f86d4b0d18031c1ac945b84af174de4e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.98/buildrules-cli-0.0.98-linux-aarch64.tar.gz"
      sha256 "7711e16dfc95a54c36f36405e8773a5bf7eda96b159ddb534137e66c90ab6a24"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.98/buildrules-cli-0.0.98-linux-x86_64.tar.gz"
      sha256 "17ceefe590789163d8020e21b64b63fd083a3c7ef14d7ca5aa9df847219e69e6"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
