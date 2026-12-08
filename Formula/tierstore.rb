class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.250/tierstore-0.3.250-macos-arm64.tar.gz"
      sha256 "ef8d1c36a7eae0d8103368770a015ea06602a85f9081d76556beafa702ddfc95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.250/tierstore-0.3.250-linux-aarch64.tar.gz"
      sha256 "ead44fa1219be86f021574ce9ad40d1515f1f5c50b59e61065f0236641467a7f"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.250/tierstore-0.3.250-linux-x86_64.tar.gz"
      sha256 "f7fe46529d689b2509887e12a15e9b63703dad23e638c0e536eae8e3a9178b39"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
