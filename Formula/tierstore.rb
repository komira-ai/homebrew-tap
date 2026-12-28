class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.305/tierstore-0.3.305-macos-arm64.tar.gz"
      sha256 "582cbffeb29dd204be2846bf58a5e4b7f5833b8bc8ed73909b04dabd6653e05f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.305/tierstore-0.3.305-linux-aarch64.tar.gz"
      sha256 "28e1c570704641e528640a9e911fe2cdbf479e9c976ff190084b65f24d3ff77b"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.305/tierstore-0.3.305-linux-x86_64.tar.gz"
      sha256 "cd293ac406ec1afb8abe52017e9861c1dfb2dfbb8f8465dc8ec0b3452a515ae0"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
