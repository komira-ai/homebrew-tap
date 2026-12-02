class Tierstore < Formula
  desc "S3 server over a hot and a cold tier of S3-compatible stores"
  homepage "https://tierstore.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.234/tierstore-0.3.234-macos-arm64.tar.gz"
      sha256 "ff3e1ab35905dfef1f47040435bbbe78c5f703983a7425fbd191c5ef2924f716"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.234/tierstore-0.3.234-linux-aarch64.tar.gz"
      sha256 "8280d9c6d943654c8aa7c1b8166ed2b1b919528215c35463425b2034229e78c0"
    end
    on_intel do
      url "https://github.com/komira-ai/tierstore/releases/download/v0.3.234/tierstore-0.3.234-linux-x86_64.tar.gz"
      sha256 "db700f1c551d0de456c1314c5ea8dea9db556660bce52143cf06b9f486339ec7"
    end
  end

  def install
    bin.install "tierstore"
  end

  test do
    assert_match "tierstore #{version}", shell_output("#{bin}/tierstore --version")
  end
end
