class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.112/buildrules-cli-0.0.112-macos-arm64.tar.gz"
      sha256 "8550e959e3cc5335b6cb97085a51871184a32671aea410ba9be61ce3e41a1d87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.112/buildrules-cli-0.0.112-linux-aarch64.tar.gz"
      sha256 "6850dcdee85d75e86141df639ee726059c2699dbc55a3cd095618a63cf7f5e14"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.112/buildrules-cli-0.0.112-linux-x86_64.tar.gz"
      sha256 "4faeb859ca675592087d6091d65d902939cf76ce61aecf64ad2843bb83b5b9ed"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
