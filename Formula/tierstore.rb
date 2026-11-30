class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.222/tierstore-0.3.222-macos-arm64.tar.gz"
      sha256 "4eb019b6737447baeaef6f95329a7f0861f9933efc8a925a9c6db6e87f97ed56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.222/tierstore-0.3.222-linux-aarch64.tar.gz"
      sha256 "9b53290459ceece5cbb3a60832a34865ded209a8c0bcc927d44b9dc18c2b0a9e"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.222/tierstore-0.3.222-linux-x86_64.tar.gz"
      sha256 "8290ae99fc0fd730ed17eea1951c7bfbcd95c68cfa5247cd8ae17d74c33620df"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
