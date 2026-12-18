class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.110/buildrules-cli-0.0.110-macos-arm64.tar.gz"
      sha256 "a716d0b3a50f2028e17dbdaf7da7263435a9985006116cf9736451ffd0d6fe95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.110/buildrules-cli-0.0.110-linux-aarch64.tar.gz"
      sha256 "31a85ef46986bfae21a720aa7b82760814c5eed083d3fd2efc2f92ff014dc354"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.110/buildrules-cli-0.0.110-linux-x86_64.tar.gz"
      sha256 "99d093a875bbc6b7006359e3f7d67b85a8d59928c7d5f170c8821a22be4d7bf8"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
