class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.300/tierstore-0.3.300-macos-arm64.tar.gz"
      sha256 "1ee4afc7f7838b5e7d8e764ad81638f92ce49b978f222eea60c5c9a6863ddc91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.300/tierstore-0.3.300-linux-aarch64.tar.gz"
      sha256 "6947ac73915f16a2a5d2961d22bb5282176be33a75f0ad4c357d70ba515adc56"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.300/tierstore-0.3.300-linux-x86_64.tar.gz"
      sha256 "53a9a9bff8666c81bea639704fc8840cb7202dd3227c3ba0c575f90155fb014a"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
