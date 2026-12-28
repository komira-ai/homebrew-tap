class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.118/buildrules-cli-0.0.118-macos-arm64.tar.gz"
      sha256 "714447426d7d402b6161dfefbf5a1ae0fd56e67b59e0f61431c0dae06a2e6511"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.118/buildrules-cli-0.0.118-linux-aarch64.tar.gz"
      sha256 "c952c48ab8882b5af5dceb4318ec69974e27644cea38fa72a5b93dcb8ba0cc0b"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.118/buildrules-cli-0.0.118-linux-x86_64.tar.gz"
      sha256 "5673fa1a8b69de42513f7cfdf0a9d1e0e12bb56118adfbb442e94015cf0ecec0"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
