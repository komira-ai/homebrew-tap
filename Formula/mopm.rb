class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.155/mopm-0.0.155-macos-arm64.tar.gz"
      sha256 "caedc14b99f4fc0392d58b02fc5d4c7646529ed4c270af46fb1367b19ae0078e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.155/mopm-0.0.155-linux-aarch64.tar.gz"
      sha256 "6653f509bfcb1390ae07059bbf196681b3dc981c044d4175583ac38054144929"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.155/mopm-0.0.155-linux-x86_64.tar.gz"
      sha256 "9bd88cd1a8ba849dd6d87f23901dc811e2ba560d88ad33f4cdeddc20ccfb80ad"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
