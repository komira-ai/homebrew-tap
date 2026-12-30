class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.312/tierstore-0.3.312-macos-arm64.tar.gz"
      sha256 "1550e4e57593e00c1da336e276e4ace8990a2057d52becbc854676241196333e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.312/tierstore-0.3.312-linux-aarch64.tar.gz"
      sha256 "3ea1af0b42e9e2a793c8fffd16425d094ec071de4552c4e4dc35715b7814fc2c"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.312/tierstore-0.3.312-linux-x86_64.tar.gz"
      sha256 "b8e34d66386e29592788233a6e8c06667a0c1056e25dca936468c3efa9259b15"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
