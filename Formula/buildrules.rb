class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.94/buildrules-cli-0.0.94-macos-arm64.tar.gz"
      sha256 "2e9044b495088e64cc489c4ef69348e2bd5a577c464493c1bee3070866c6e6f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.94/buildrules-cli-0.0.94-linux-aarch64.tar.gz"
      sha256 "ff4004c45492ba1eecad43d35607a32dfa67aa4aedd7136c5c88daa806595814"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.94/buildrules-cli-0.0.94-linux-x86_64.tar.gz"
      sha256 "8fb30061348e4c98c1418cc31b95e1120e4ae39f285145994ff99efc68bc2a17"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
