class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.162/mopm-0.0.162-macos-arm64.tar.gz"
      sha256 "2b246c9877be0e15995e2865cbf21e6a8884c55c4c6114d15703db477adb3abd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.162/mopm-0.0.162-linux-aarch64.tar.gz"
      sha256 "ca9c9708ba9a5a481c5c5849f364377f2c6e4a9f62990ff5d18a220f4eb8e603"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.162/mopm-0.0.162-linux-x86_64.tar.gz"
      sha256 "ec1e272ba1a67414600e5e0c56ae49c457a59aae016cd4357f52fcce245e5a52"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
