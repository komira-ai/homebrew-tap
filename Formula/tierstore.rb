class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.318/tierstore-0.3.318-macos-arm64.tar.gz"
      sha256 "5b5d143ddd25813d9ee10c4d96b4cba716fcd88d0138a3e7cca8b930a267f859"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.318/tierstore-0.3.318-linux-aarch64.tar.gz"
      sha256 "6f855a383768f33149bdf780d59d16d540c11d190e452aea3a5541051b3bb5b0"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.318/tierstore-0.3.318-linux-x86_64.tar.gz"
      sha256 "9786732cabd0e8ae8627a7a7ae666a47e9823751a52d0dbf9ad173eea382cf16"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
