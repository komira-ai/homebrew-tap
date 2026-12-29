class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.174/mopm-0.0.174-macos-arm64.tar.gz"
      sha256 "9a78bbc4fbce24383c1c1827e27d807102ba6a4afc0ab6227b4de0c0da1d559e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.174/mopm-0.0.174-linux-aarch64.tar.gz"
      sha256 "a11599ed79642b9e81bcf29769728b90505f9c84136bb11e128d3b01e8129bc2"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.174/mopm-0.0.174-linux-x86_64.tar.gz"
      sha256 "f02365cb6a95b78a4ec5e5d8db13bb8c06eb586629bed1d3089eb5ec11038147"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
