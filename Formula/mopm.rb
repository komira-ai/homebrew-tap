class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.159/mopm-0.0.159-macos-arm64.tar.gz"
      sha256 "c363c7aa90dbbdfa409246c13d9ccdade3ffaeac9b4870b01bb6fc8537d80ae5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.159/mopm-0.0.159-linux-aarch64.tar.gz"
      sha256 "4be475410bf7967b80ff69c3ec879b91ad022a6519c7f54cec1fd45b1c0839cd"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.159/mopm-0.0.159-linux-x86_64.tar.gz"
      sha256 "6000fa0fca0de2b91fd44230abbc8431cdb0227b024a680b7954f8b1a6369383"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
