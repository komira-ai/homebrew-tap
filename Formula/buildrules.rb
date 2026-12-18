class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.108/buildrules-cli-0.0.108-macos-arm64.tar.gz"
      sha256 "6c04fa0bd961a65b28cd059a638c870128ac623bbba0b590df8461b4339715a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.108/buildrules-cli-0.0.108-linux-aarch64.tar.gz"
      sha256 "eb5013d77336c81ff7a0d78cf5dd4380dcffac2a404937a851cbc3782b3b6ed3"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.108/buildrules-cli-0.0.108-linux-x86_64.tar.gz"
      sha256 "97e9c01904299ed22ed7893431fd63fcf4db9c8bd2149432ca08dc0dd0b401d2"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
