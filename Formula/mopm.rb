class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.171/mopm-0.0.171-macos-arm64.tar.gz"
      sha256 "f9a63348155bbe7e9e91fafd2d1e44144048df9f30fa90df4c7a16cce1de5124"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.171/mopm-0.0.171-linux-aarch64.tar.gz"
      sha256 "e1e61bb935d1143baa414579e0516ddddf6b192704aa280b9aba8081e2e7454e"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.171/mopm-0.0.171-linux-x86_64.tar.gz"
      sha256 "8964e1d2bc92c97fb57ba04cc10aae909c90d76e00c461fb7df027e093249e3e"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
