class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.109/buildrules-cli-0.0.109-macos-arm64.tar.gz"
      sha256 "8291ebaa575675b8fd94c035f0e1a88b4034c38299d22f33020846573c7b4bf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.109/buildrules-cli-0.0.109-linux-aarch64.tar.gz"
      sha256 "33fb1cb8f4eae9e1b7c1f3a177938c38aa8c516633966990bddd9be20d167eda"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.109/buildrules-cli-0.0.109-linux-x86_64.tar.gz"
      sha256 "d84a5f2ae9184f3f3db1f7f9f1152a2bf4f30aca140c90e8b8b2567f3dd870a9"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
