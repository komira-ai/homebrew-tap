class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.95/buildrules-cli-0.0.95-macos-arm64.tar.gz"
      sha256 "5eb971651fe84049d38cf90fc73c8fb273376f02d35de36c0c5a71d684e0069a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.95/buildrules-cli-0.0.95-linux-aarch64.tar.gz"
      sha256 "351faa4b899d5fb641f42e3e3c2545ef4dfd5554f2ec83d02ae45cd5c53a738e"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.95/buildrules-cli-0.0.95-linux-x86_64.tar.gz"
      sha256 "f93cb6d49275ece6029c6a5b61957c0c0403617b433266cc620f3866ebd73b61"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
