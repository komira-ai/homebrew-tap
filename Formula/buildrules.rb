class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.122/buildrules-cli-0.0.122-macos-arm64.tar.gz"
      sha256 "235263e281a339de16e3d34422e92ea468efa0bd3d951041f3a1bda492a40581"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.122/buildrules-cli-0.0.122-linux-aarch64.tar.gz"
      sha256 "5ca72a5ab1dedff53db5598ed567771ff9fb218b94cd7d3c0a1f295ff1c4049b"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.122/buildrules-cli-0.0.122-linux-x86_64.tar.gz"
      sha256 "35e40e58b56587a9d956228fb37cc27673f719ff9fc495cfed8bccf8646b090d"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
