class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.154/mopm-0.0.154-macos-arm64.tar.gz"
      sha256 "64f492aa53efcf887d26704c5ad78a4e14701a4593f054ac2549d095c6568502"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.154/mopm-0.0.154-linux-aarch64.tar.gz"
      sha256 "3b4b35792b98583a9e5a8345ee036419ccca076ea76ff54e5997bc6730ae3007"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.154/mopm-0.0.154-linux-x86_64.tar.gz"
      sha256 "4705a178dcc600a0c423c82738642ac546f13d9416d9bc13988ee0463a26b525"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
