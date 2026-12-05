class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.152/mopm-0.0.152-macos-arm64.tar.gz"
      sha256 "a53e174de31d71dd3e05d517fbae5825c065ccd921ae45fa4ab21ca59949a423"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.152/mopm-0.0.152-linux-aarch64.tar.gz"
      sha256 "e987d39fb902d562f2bea11b6cd96c4403bdcf14980090581e7b1c74ae531df3"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.152/mopm-0.0.152-linux-x86_64.tar.gz"
      sha256 "b3648def387da59c08f3e865a480cf95e90ebc741d28e1753fb3f37642a9d3b3"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
