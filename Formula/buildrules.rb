class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.88/buildrules-cli-0.0.88-macos-arm64.tar.gz"
      sha256 "dff89c141290122680c97e08a9c310d073527713175c4e6d03b308f84f0f2aa6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.88/buildrules-cli-0.0.88-linux-aarch64.tar.gz"
      sha256 "e0ca6f12c7a969b68de407d06675c199a251838e002751b5be8f5f45ce469ab9"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.88/buildrules-cli-0.0.88-linux-x86_64.tar.gz"
      sha256 "4c12ccaf77ce25f312c2d184520e5e08c76c569d06499930f435cab297046d9f"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
