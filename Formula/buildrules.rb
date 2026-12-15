class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.102/buildrules-cli-0.0.102-macos-arm64.tar.gz"
      sha256 "63a701344f26a9d804e37d5cffc0a1d737baef1a337900fcc926249925c4eb7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.102/buildrules-cli-0.0.102-linux-aarch64.tar.gz"
      sha256 "e3b59a725210556926f3b4837c30dc116a7ffe3941c30005986f5f579d68758e"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.102/buildrules-cli-0.0.102-linux-x86_64.tar.gz"
      sha256 "fe11887311f74f0da553de584c0a54a4dd4b514c5671b61e4880cd5bbe960e3a"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
