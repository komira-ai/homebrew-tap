class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.119/buildrules-cli-0.0.119-macos-arm64.tar.gz"
      sha256 "4f41316f130533a390aac07589c35117fdc32249d3d95a386072c6730d167818"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.119/buildrules-cli-0.0.119-linux-aarch64.tar.gz"
      sha256 "1c016c9890522d41fcc45911e30496538c198811027fa083aeac780a993f431d"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.119/buildrules-cli-0.0.119-linux-x86_64.tar.gz"
      sha256 "6bb15c1827586753c960769478cc617692612b522281e7285851ec75f89b58c1"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
