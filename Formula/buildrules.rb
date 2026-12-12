class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.101/buildrules-cli-0.0.101-macos-arm64.tar.gz"
      sha256 "dc45bf11f7595959f798aab50e25a0b3932ee2e504124203e530bbf1afceeba5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.101/buildrules-cli-0.0.101-linux-aarch64.tar.gz"
      sha256 "b780ffc4ac481c95d441ace4eaf98870af0eddebc9a4ccda46753d12279db2db"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.101/buildrules-cli-0.0.101-linux-x86_64.tar.gz"
      sha256 "2b7fc3441294bf097a92e23973390559fa44cc0fa3582ca3a606c23ca230b4af"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
