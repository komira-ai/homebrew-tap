class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.169/mopm-0.0.169-macos-arm64.tar.gz"
      sha256 "16f57c12c11f48c1025c71454c49892ef9a2e47e2f784d1d520d17b1a89d34be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.169/mopm-0.0.169-linux-aarch64.tar.gz"
      sha256 "5d040b52689c5b23108c2d48504302f11030802c4e7faf2713305949ae09ae54"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.169/mopm-0.0.169-linux-x86_64.tar.gz"
      sha256 "3f87dc93f3d08f4dcdec415a6e2d599fa9b3b1665c91223b4b0caef0b8967494"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
