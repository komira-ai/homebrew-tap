class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.93/buildrules-cli-0.0.93-macos-arm64.tar.gz"
      sha256 "6f084c0fb123a532ef800110c319e571d013ee18cfebe3158b340875e14edb6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.93/buildrules-cli-0.0.93-linux-aarch64.tar.gz"
      sha256 "d1eb013add2ce2dbe3cdd83f43695cd3d2448c1d1a5dfa12a3b5178f69bdf60a"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.93/buildrules-cli-0.0.93-linux-x86_64.tar.gz"
      sha256 "c58232306bc34731e2a329f07e5b4f82f9e61d96e7efb51d3575130ec7f96d05"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
