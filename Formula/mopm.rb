class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.163/mopm-0.0.163-macos-arm64.tar.gz"
      sha256 "b2575f0d1e7bf41c4f76488cdc461bf0a13e221977d2692d60154ee3b7bef413"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.163/mopm-0.0.163-linux-aarch64.tar.gz"
      sha256 "aa07e60f421a550fd0af997c1dadd48ca9836ceafc49e91f3da9ef3a39f4ad28"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.163/mopm-0.0.163-linux-x86_64.tar.gz"
      sha256 "9c22c247a533c35026c65c15ed9d1246b49198665e53f95861746f1cde39bc72"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
