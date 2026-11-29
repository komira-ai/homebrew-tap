class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.87/buildrules-cli-0.0.87-macos-arm64.tar.gz"
      sha256 "f4eb81d60f00463aeb6006dc7cfd0f7fb8a5d84538a8815451f90d2ba57010d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.87/buildrules-cli-0.0.87-linux-aarch64.tar.gz"
      sha256 "ce19888d643a0ac6030cce003b6d7d9247f7db8e6e81a77e6674597cb08ac4f9"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.87/buildrules-cli-0.0.87-linux-x86_64.tar.gz"
      sha256 "54adfab9b09c275aed9c8b650ac439c68c7881120108d0c9a9ef9a53815c229d"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
