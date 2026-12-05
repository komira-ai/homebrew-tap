class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.153/mopm-0.0.153-macos-arm64.tar.gz"
      sha256 "a43e0aceff987e5deba63b12d523f6ead398f5a9542693e1355f396fd589ab78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.153/mopm-0.0.153-linux-aarch64.tar.gz"
      sha256 "a7c26f798a990b854dbaedaf38995616e3d0fe1190873e9c05ed4f24f03d4db5"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.153/mopm-0.0.153-linux-x86_64.tar.gz"
      sha256 "56e1981c627a471777117f91b075b1285032c90b76ffeebb8b15eecf88302046"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
