class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.157/mopm-0.0.157-macos-arm64.tar.gz"
      sha256 "577b2f6dd55cb63768b2f2b086d3255a6e4aff5be36ac54a3cef8e74370ab994"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.157/mopm-0.0.157-linux-aarch64.tar.gz"
      sha256 "96156a1d5a105c786aa21dc5220cb6cbcdf29a143cf52fe829e89196ac70aae0"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.157/mopm-0.0.157-linux-x86_64.tar.gz"
      sha256 "8644d94a444f9c19e7d3082f8d37ec85a83095959a75b4b75d1726437d2eb408"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
