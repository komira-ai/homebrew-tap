class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.167/mopm-0.0.167-macos-arm64.tar.gz"
      sha256 "d4c90db92f9f8c8a5107c7815456bce41e97231fb6a8e32c197c49ce1c44f9a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.167/mopm-0.0.167-linux-aarch64.tar.gz"
      sha256 "f184799c5f5cae591725f822655b5822a9454cab78d573cec50473285e9cb72d"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.167/mopm-0.0.167-linux-x86_64.tar.gz"
      sha256 "cccc71fc67c825c34c3f4dc76aa19f8a859012219381c3ad6bf794d89d069965"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
