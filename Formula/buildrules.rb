class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.114/buildrules-cli-0.0.114-macos-arm64.tar.gz"
      sha256 "d77de8f0b374f17186da0be93118dbbdb0b0b0ebb0ab5c128945d8a87ad4c14c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.114/buildrules-cli-0.0.114-linux-aarch64.tar.gz"
      sha256 "1974fcb1c95c06af5b711258869eae29a7c0ac41830bfe57674415756843094d"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.114/buildrules-cli-0.0.114-linux-x86_64.tar.gz"
      sha256 "abe19e88c5c632c92a183ea4308c4e58d7f6b300d624b829f6030cc404a19397"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
