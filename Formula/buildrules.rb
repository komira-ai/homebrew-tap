class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.89/buildrules-cli-0.0.89-macos-arm64.tar.gz"
      sha256 "439271c4d1fb50cf84513d21086346e96e743a0e1c6931b220a96dd33c1e2c90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.89/buildrules-cli-0.0.89-linux-aarch64.tar.gz"
      sha256 "d014855cc87b94e2e6638bcbe5a531bd90b8098b716ebbc25fda9a4a929f84a4"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.89/buildrules-cli-0.0.89-linux-x86_64.tar.gz"
      sha256 "de3c13d74aa4c4a5e10debfc526461323ff183435c1504d25a9cfeccd58fd72f"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
