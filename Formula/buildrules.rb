class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.105/buildrules-cli-0.0.105-macos-arm64.tar.gz"
      sha256 "f5b61aee01a6f573d18a63481e3c5d10692054268c2e25f2f704f15d4d0a0051"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.105/buildrules-cli-0.0.105-linux-aarch64.tar.gz"
      sha256 "af2a0eb14fc08ff88f8373fe5e5bd5b5c71efc00afccac743bf6877ee91d83ae"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.105/buildrules-cli-0.0.105-linux-x86_64.tar.gz"
      sha256 "de409970314427db68169eea8c91ad22dad5f073f20c76f32c225b5a91169154"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
