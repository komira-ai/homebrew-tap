class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.103/buildrules-cli-0.0.103-macos-arm64.tar.gz"
      sha256 "920de401dd70347570d1f53fdbf90016e2720a3d4e75095319bddf6bfedfb82f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.103/buildrules-cli-0.0.103-linux-aarch64.tar.gz"
      sha256 "bcda97837a8f2198ac53c6bfe9f2fca310c2b8379a83fa007084c236bf3b87a8"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.103/buildrules-cli-0.0.103-linux-x86_64.tar.gz"
      sha256 "6eb31e9a746e09ba92c21acaece856bcb63ee8481a78de970e7cd1c5fd98d416"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
