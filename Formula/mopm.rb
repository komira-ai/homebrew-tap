class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.151/mopm-0.0.151-macos-arm64.tar.gz"
      sha256 "01dd0caa293bdb59606e4d3cdfdca2ebce15c81c72992d4acafd1a5c8be3672a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.151/mopm-0.0.151-linux-aarch64.tar.gz"
      sha256 "61b793c08884195006e39dd5a1a5da2018ef8ee142f86197b083c109cc0dcca6"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.151/mopm-0.0.151-linux-x86_64.tar.gz"
      sha256 "fb0f18458daa675a0aa152c88e2087666b9c907484cc906df54b41c08fa6339f"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
