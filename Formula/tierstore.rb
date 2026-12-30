class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.321/tierstore-0.3.321-macos-arm64.tar.gz"
      sha256 "abe4c488a508f995d3e6bc0994156cc29c5a5e71d548f43c35add9ca706c6c8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.321/tierstore-0.3.321-linux-aarch64.tar.gz"
      sha256 "2d77e2bbda9c26733eca48db740e5f18d231595b9be90c7e71e096ff05580fcd"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.321/tierstore-0.3.321-linux-x86_64.tar.gz"
      sha256 "8f18b4f1405b88a7037ee44ef24a0fc9d38b5a442fb9141edddd223803db242d"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
