class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.156/mopm-0.0.156-macos-arm64.tar.gz"
      sha256 "f3f74ac6d8ea860b2d40bb54d97dc9c34c9edf09e64433499a831bf874afa9d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.156/mopm-0.0.156-linux-aarch64.tar.gz"
      sha256 "f5bb7e1ddc25fb2c53b58779da4ecb6e36e9dae62dac5a4e78e48f315f5638a8"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.156/mopm-0.0.156-linux-x86_64.tar.gz"
      sha256 "555335064048b3d90b2215ee190c01cd696abf12b235eff0d0321946d3f16578"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
