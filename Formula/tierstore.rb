class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.238/tierstore-0.3.238-macos-arm64.tar.gz"
      sha256 "b92d5750142eaa4d20cf86b1b7982d69253fa65995ae24b42965528b356f76a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.238/tierstore-0.3.238-linux-aarch64.tar.gz"
      sha256 "bae7b8f8ef0325241badd3342f13c684c5eeef5d1d6e2c65640b6dc5f9e58461"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.238/tierstore-0.3.238-linux-x86_64.tar.gz"
      sha256 "bebe11cb881879b2005e70c8cd869208607f2e15764bb924a53dcb0f356acc17"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
