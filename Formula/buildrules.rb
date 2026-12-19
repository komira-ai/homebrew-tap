class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.115/buildrules-cli-0.0.115-macos-arm64.tar.gz"
      sha256 "59f12be05ff7e5cb3cee1f96f9998f34c02be1441f2d5b2065d01f2408bcde4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.115/buildrules-cli-0.0.115-linux-aarch64.tar.gz"
      sha256 "37d4f088c92f8d12f86276ff92e1adc8a6b7f657d6a1cf4386ef19fa45fcd9bb"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.115/buildrules-cli-0.0.115-linux-x86_64.tar.gz"
      sha256 "b2a276a5f832735887097d3052aaa110f0e852272d95e1d6a64b87261a174816"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
