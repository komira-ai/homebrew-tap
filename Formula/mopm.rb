class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.150/mopm-0.0.150-macos-arm64.tar.gz"
      sha256 "6a3e79844f4281fc1a9bc14ed0a1d17fd604c8847e885ed5f9a1f599829ef7bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.150/mopm-0.0.150-linux-aarch64.tar.gz"
      sha256 "edf14f19d9219e2ec8c20d1b437cb190fa19c3f685773f66bb551fb444f63581"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.150/mopm-0.0.150-linux-x86_64.tar.gz"
      sha256 "e358b4fde8508b4e0f66235f11c356f7aa5588ea7111f0e2042de1aa9944e25f"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
