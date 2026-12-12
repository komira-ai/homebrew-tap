class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.100/buildrules-cli-0.0.100-macos-arm64.tar.gz"
      sha256 "6b3289b96a5b5548e727c55bc0e1ca29d9730e06f508650c8d8e1abf93633b9f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.100/buildrules-cli-0.0.100-linux-aarch64.tar.gz"
      sha256 "41e4c7252d197018a4f07a9a39b9b1e464e89e1ac6ce6564c2a032d8887acf34"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.100/buildrules-cli-0.0.100-linux-x86_64.tar.gz"
      sha256 "d0fb2c743966c995d686ed186c46a11c22891c4799ac0b82941ba0b728984af2"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
