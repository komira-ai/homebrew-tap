class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.127/buildrules-cli-0.0.127-macos-arm64.tar.gz"
      sha256 "837a6ad8d37e48816e14edf2493d48737764cc74064a2bda82d72a23aa48ad8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.127/buildrules-cli-0.0.127-linux-aarch64.tar.gz"
      sha256 "36a7878112e3a472b656c7d5801a18071189e5b883893868a7be2907533fd364"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.127/buildrules-cli-0.0.127-linux-x86_64.tar.gz"
      sha256 "efbca4b17a9a749b94a9367dfe0b27a36bc20968964f609685d76516fbdce8c1"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
