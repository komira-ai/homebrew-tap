class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.170/mopm-0.0.170-macos-arm64.tar.gz"
      sha256 "7c5c98aa029a41682e4519af1df22517d893ea1c6cb7f8ad0ef1b6f8005210ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.170/mopm-0.0.170-linux-aarch64.tar.gz"
      sha256 "86b7b19d2f50866967bc87244ea9297c0263eced13a0642f3c12773845d095a6"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.170/mopm-0.0.170-linux-x86_64.tar.gz"
      sha256 "56dfacd4044a5f5845322105b0d04b1ab32a5597be85346958ab96df91225768"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
