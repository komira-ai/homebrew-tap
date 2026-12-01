class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.91/buildrules-cli-0.0.91-macos-arm64.tar.gz"
      sha256 "ce63cd4a82ddece51d343a5763b1aaf86a823ce51788711f0e88ad240132f855"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.91/buildrules-cli-0.0.91-linux-aarch64.tar.gz"
      sha256 "786a2bc2e7b78984dffb5ddd641606d70f933f16fb003735181179aae339449d"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.91/buildrules-cli-0.0.91-linux-x86_64.tar.gz"
      sha256 "c7d820dfa939289fa8598dda0e905a99f4308e4262e2cc6e1078a52871f492a7"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
