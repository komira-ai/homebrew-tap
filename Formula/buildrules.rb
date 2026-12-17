class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.106/buildrules-cli-0.0.106-macos-arm64.tar.gz"
      sha256 "21d10eaac5dbdb91334d133683e8b8cc34eec378ae7c164a555fa2ada4a978c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.106/buildrules-cli-0.0.106-linux-aarch64.tar.gz"
      sha256 "296b83d619926a7e33b91184186e837a7bf0b9f478a93c53782e6ae9704605c0"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.106/buildrules-cli-0.0.106-linux-x86_64.tar.gz"
      sha256 "3532c44b8ba58eecd2612912379122609c5f641f3b62084aa870cac4a4542b1e"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
