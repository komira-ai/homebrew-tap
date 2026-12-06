class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.246/tierstore-0.3.246-macos-arm64.tar.gz"
      sha256 "5a6fa6e1d2074174d5012b68d8e0d804f8727aef6ed3622770e3a9a761378cab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.246/tierstore-0.3.246-linux-aarch64.tar.gz"
      sha256 "2403a799f74dbdff1c717cd677e4e97adaffd7d7fb9b704836a8d8ae7b0eaecb"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.246/tierstore-0.3.246-linux-x86_64.tar.gz"
      sha256 "9546e0c59fd98dac03e4bd1a42580c38cb8bf5102aef89088eedd09be974a19f"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
