class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.292/tierstore-0.3.292-macos-arm64.tar.gz"
      sha256 "781f0de040e416ae38369092f7c9298e915eb567803e0f0592cdfdfaf1d73e02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.292/tierstore-0.3.292-linux-aarch64.tar.gz"
      sha256 "935958103ae802ab1557e811f60c0f9cccbb4ee50fabc6d4d00c50847fb7fabf"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.292/tierstore-0.3.292-linux-x86_64.tar.gz"
      sha256 "a35c5720835ec39cde7f3fcf49c6bf9c2163dd76771777f02b36def0bd828d95"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
