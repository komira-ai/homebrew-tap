class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.168/mopm-0.0.168-macos-arm64.tar.gz"
      sha256 "928b68a63d19583b2ceafb3bc39b6f91f3c9118d142e6eba37b0b63fe0e9b886"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.168/mopm-0.0.168-linux-aarch64.tar.gz"
      sha256 "390adbe06b885c8814a459d7e67e53eb83a6a16f08651caad8a9b8515d90e7e0"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.168/mopm-0.0.168-linux-x86_64.tar.gz"
      sha256 "10c7d88b75b66af32945228ba54b15addf6713b70ab9acc2255b5a30f004ab26"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
