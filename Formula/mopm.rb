class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.161/mopm-0.0.161-macos-arm64.tar.gz"
      sha256 "48d9fec4d06954b41465fd0c6062060bd915c5513c6093e5270f5cd714102564"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.161/mopm-0.0.161-linux-aarch64.tar.gz"
      sha256 "112913b2aa043c85b188e4ff872e4d806aa0ffb0c70f1270098f4f8d5e33f6f2"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.161/mopm-0.0.161-linux-x86_64.tar.gz"
      sha256 "978f9005382006a180406cf01973d63fb37fb0ba476a18ffd3893b0ba7eb214c"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
