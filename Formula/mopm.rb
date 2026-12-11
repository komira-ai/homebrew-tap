class Mopm < Formula
  desc "Package manager for Mojo"
  homepage "https://mopm.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.160/mopm-0.0.160-macos-arm64.tar.gz"
      sha256 "2fe0de58fa39c39a827e524a6614980482071105f6cb5de5aa7e517fe135d4a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.160/mopm-0.0.160-linux-aarch64.tar.gz"
      sha256 "daf8f40f1c477ccbc6bb019a924160af870d5ce77aef764ad445e0299a96afa2"
    end
    on_intel do
      url "https://github.com/komira-ai/mopm/releases/download/v0.0.160/mopm-0.0.160-linux-x86_64.tar.gz"
      sha256 "c01aadb980cdafd37d4923847190d4e916585fd762c107094d3c28c9abf35377"
    end
  end

  def install
    bin.install "mopm"
  end

  test do
    assert_match "mopm #{version}", shell_output("#{bin}/mopm --version")
  end
end
