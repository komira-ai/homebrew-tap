class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.107/buildrules-cli-0.0.107-macos-arm64.tar.gz"
      sha256 "fe4732c2cb9b90240c0ff457cb518d70221ea8c6976d9eb1d6d81ff34614bc25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.107/buildrules-cli-0.0.107-linux-aarch64.tar.gz"
      sha256 "fe5a8b8ffe95edb0477d82078ee91b30c5e416ab2cf2f80a0799d9d545e4f366"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.107/buildrules-cli-0.0.107-linux-x86_64.tar.gz"
      sha256 "6efc2db10c52eabc3e1b36ccf034d9ca090f081400967cba25084636f2c89a88"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
