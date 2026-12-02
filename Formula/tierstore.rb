class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.237/tierstore-0.3.237-macos-arm64.tar.gz"
      sha256 "a7069f7428472c0097152bb7c04f651566a1a47bbf210f3917b51c992a3a3461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.237/tierstore-0.3.237-linux-aarch64.tar.gz"
      sha256 "94971fa3018eeee17654833dcda2d943ccecd1b73d39cd166ec542a884a46143"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.237/tierstore-0.3.237-linux-x86_64.tar.gz"
      sha256 "0373b2d2f188382887eaac3a88e37eb90f311211a763655bd52289031969f122"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
