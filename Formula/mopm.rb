class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.166/mopm-0.0.166-macos-arm64.tar.gz"
      sha256 "6f0b41ff8682ec596b2ee8b25eec0dc6dc4a7ac2495a5abc5843f5016f3303e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.166/mopm-0.0.166-linux-aarch64.tar.gz"
      sha256 "e38f7696a1a55c33146b3b3819565dcb45d4382d07cd55897a9efcd472242c60"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.166/mopm-0.0.166-linux-x86_64.tar.gz"
      sha256 "8ea22f03edfd1a64c0b9fb30e6bda8ecbc9b8bd50f42f55dd30e7599f3b487c2"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
