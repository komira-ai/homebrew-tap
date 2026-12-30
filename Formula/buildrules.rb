class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.121/buildrules-cli-0.0.121-macos-arm64.tar.gz"
      sha256 "11acb3ac4e1614626015bd83ab006633649c8a37ed1c8d86ec4dd6667f72d448"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.121/buildrules-cli-0.0.121-linux-aarch64.tar.gz"
      sha256 "6074db32a13485bf7785fe381090c3d1c915bb2efadc21cceafa2f509dfe0f4c"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.121/buildrules-cli-0.0.121-linux-x86_64.tar.gz"
      sha256 "bd3a856b5b982219cdd8d2dfb7f3b6a9de8b26d4ca32d07e1700494ad33ad9a7"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
