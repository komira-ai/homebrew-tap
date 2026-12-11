class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.164/mopm-0.0.164-macos-arm64.tar.gz"
      sha256 "2977a3adf508ebc9c5d9ee8950f9a09dd51aebe31af9ad557f606d7dd7d34ad8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.164/mopm-0.0.164-linux-aarch64.tar.gz"
      sha256 "1c3b1ecbb2f89311b0f2b6da17cc8a87cc847b643fc5a260dc64e66383c8a525"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.164/mopm-0.0.164-linux-x86_64.tar.gz"
      sha256 "e4da6d98434cb273b897645356a6cb1bd396ccabc8c852d5778870f533e6afec"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
