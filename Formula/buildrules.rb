class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.125/buildrules-cli-0.0.125-macos-arm64.tar.gz"
      sha256 "dbf9b456b413e3474045d2f4d14da3305a5a186d2b4b84a1d30eadcee7f6d52f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.125/buildrules-cli-0.0.125-linux-aarch64.tar.gz"
      sha256 "606926dd4d8eeb163d370cdde4d118e83fd61994b894accf6392c2f81e920ba1"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.125/buildrules-cli-0.0.125-linux-x86_64.tar.gz"
      sha256 "8d76ce78135b3df0a0a715739a44f7a0d4330816468e559726e8e32e06fcfd10"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
