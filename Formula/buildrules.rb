class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.126/buildrules-cli-0.0.126-macos-arm64.tar.gz"
      sha256 "c1a764e47c42a10f03e9499deefe32b10e8e94b68467c92666639d7cfca71ab4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.126/buildrules-cli-0.0.126-linux-aarch64.tar.gz"
      sha256 "f04bd19e79889c8d348cd04f32432e77e2e97c48643b77ccc86afd026473dae0"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.126/buildrules-cli-0.0.126-linux-x86_64.tar.gz"
      sha256 "6a2fc89a6eecfc31f6715ea399023cf83dff3f3b054b212a25b2e8d8aece6ae5"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
