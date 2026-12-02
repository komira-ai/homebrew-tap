class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.92/buildrules-cli-0.0.92-macos-arm64.tar.gz"
      sha256 "b3dd8d26b867efdccb261857f1e87aef41a1e6a5959a5dd23ccc375508f02a07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.92/buildrules-cli-0.0.92-linux-aarch64.tar.gz"
      sha256 "d4a99b1c4b59d12eac9fa5640520a2b968b5808ec4d1fc1c47b04c39db0cf927"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.92/buildrules-cli-0.0.92-linux-x86_64.tar.gz"
      sha256 "5ee438b885911ca07a26235fbc03efd3579b6663b9ddf3769554923bdebc7d69"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
