class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.104/buildrules-cli-0.0.104-macos-arm64.tar.gz"
      sha256 "fd00e516c8d30716f5f043753e930e4929465104b4cb5e9e7254237be9c0144e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.104/buildrules-cli-0.0.104-linux-aarch64.tar.gz"
      sha256 "9b154973f9cf6666afb11b7d2d1a19056af212ea74179e64d69386c4648e8e42"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.104/buildrules-cli-0.0.104-linux-x86_64.tar.gz"
      sha256 "d2626c714bbe2d9815b217372353702451d6eb4360e8bd5b26107be1fba08259"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
