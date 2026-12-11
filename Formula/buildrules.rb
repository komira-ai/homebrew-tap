class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.97/buildrules-cli-0.0.97-macos-arm64.tar.gz"
      sha256 "a40f521d8767ff382a0ea7f48c9dfa3c3dc8660e91f1e0040470f4de88f81da0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.97/buildrules-cli-0.0.97-linux-aarch64.tar.gz"
      sha256 "74141057f560ee7abb955c83fdc619894cb96cf020a4d6f95e3d3cb85fc1709e"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.97/buildrules-cli-0.0.97-linux-x86_64.tar.gz"
      sha256 "68b1f9888bd939a053df965e0bf5071488981862a15222fe143b4c0d4c3c5a8c"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
