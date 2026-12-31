class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.123/buildrules-cli-0.0.123-macos-arm64.tar.gz"
      sha256 "b95a1cca6bfdc01eedc82dae7caea877fe40ac75cd454ffdc510ae34c0e6b619"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.123/buildrules-cli-0.0.123-linux-aarch64.tar.gz"
      sha256 "495aeca0f9aabf019efb0ea58185795fba3d0c4d00f807bf9361004be1107e23"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.123/buildrules-cli-0.0.123-linux-x86_64.tar.gz"
      sha256 "0e68f54c6092e46f9a0e538dcfd49a49191e94b4f1fdd4e0542ccdee6e7d0b42"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
