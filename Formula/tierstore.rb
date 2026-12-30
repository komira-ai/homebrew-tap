class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.320/tierstore-0.3.320-macos-arm64.tar.gz"
      sha256 "e57d45682568326ba723d984cc3285453a288622b25f8a99ed2438bfeae882c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.320/tierstore-0.3.320-linux-aarch64.tar.gz"
      sha256 "57af62c93f213daabcc976bf30948923820358a345400820c78c2118026d0bb6"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.320/tierstore-0.3.320-linux-x86_64.tar.gz"
      sha256 "ad5d9ca51d605b62057021855b8424a328a6560be98f8768546e89d7e5d6fa99"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
