class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.116/buildrules-cli-0.0.116-macos-arm64.tar.gz"
      sha256 "b26e3cf4851814332fdd803d2500bfdc56c846c37f164dc7aeecf37ef1f357cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.116/buildrules-cli-0.0.116-linux-aarch64.tar.gz"
      sha256 "6a92c1b7e15784e4966a67cd93ecc61a51aac83ecaad9a92edd98226e7395689"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.116/buildrules-cli-0.0.116-linux-x86_64.tar.gz"
      sha256 "3a0d242616a19e57f940f58668076c09cb97f8386f731fd97759b86947713ff4"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
