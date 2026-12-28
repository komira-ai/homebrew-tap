class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.117/buildrules-cli-0.0.117-macos-arm64.tar.gz"
      sha256 "243f30f1e2d42d11126a7381f632a5312e55ba085d957c5aabae7d35c9d9d0d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.117/buildrules-cli-0.0.117-linux-aarch64.tar.gz"
      sha256 "990c5290d86b8468d517be069ff18f4e60ec938dc03ab3745bfeee5c30de99af"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.117/buildrules-cli-0.0.117-linux-x86_64.tar.gz"
      sha256 "5e4991e43ddbaf5a3251187caaf6e302505cd8088c3b19aa36ee2685a03d5d86"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
