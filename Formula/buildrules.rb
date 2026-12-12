class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.99/buildrules-cli-0.0.99-macos-arm64.tar.gz"
      sha256 "724f6fe0c2da743fc50c0c491597705ba1b77296cf009a35b289202b175e6af8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.99/buildrules-cli-0.0.99-linux-aarch64.tar.gz"
      sha256 "b19b0c0c58b5c197f683ca45ad325a2d10ffd6c78a9dcd412ee2ee22e83d74eb"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.99/buildrules-cli-0.0.99-linux-x86_64.tar.gz"
      sha256 "ade6b12af40a7b17dacf759eaa6c8ada990d114c20efd4226d55d9cf967c026e"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
