class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.120/buildrules-cli-0.0.120-macos-arm64.tar.gz"
      sha256 "dfd09e2995c075032fcaccb7835fbcd64a2c1f35dfc4133bf9f5f4be4de72eac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.120/buildrules-cli-0.0.120-linux-aarch64.tar.gz"
      sha256 "ddb8f9f6409f55a10bded5efa415cfc3718cb2315feeab16d3bf5efe5d22997a"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.120/buildrules-cli-0.0.120-linux-x86_64.tar.gz"
      sha256 "285d1250e778816779da031576020d91d1d93a636d818cb72117a367e9980eb5"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
