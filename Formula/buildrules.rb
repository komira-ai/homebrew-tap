class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.96/buildrules-cli-0.0.96-macos-arm64.tar.gz"
      sha256 "7018d769aef231665f3dee5955cde2b9dd6011e987d0d82c90a9c29aca11b3f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.96/buildrules-cli-0.0.96-linux-aarch64.tar.gz"
      sha256 "f174eb03fb339a551cede890bd9f58f91afc7569fe84525baab4eca638e41961"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.96/buildrules-cli-0.0.96-linux-x86_64.tar.gz"
      sha256 "ec3cee77af9ef2e716e4478668d963c0339cb62b08339fb74645dc396e5ae60f"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
