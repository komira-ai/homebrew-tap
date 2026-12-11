class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.272/tierstore-0.3.272-macos-arm64.tar.gz"
      sha256 "f15ebbae6d5ee491fba1d9dbc5af1d57a6f25ff25be2f309d46f733979148346"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.272/tierstore-0.3.272-linux-aarch64.tar.gz"
      sha256 "ea60de8bc7e21fed42e4c63b95fcbdb875d55fbb0b92977c929c92be93f86e4a"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.272/tierstore-0.3.272-linux-x86_64.tar.gz"
      sha256 "1076af25be760c3edb89d7a32552efe9c14cc4864536604f2b1fc2b564535114"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
