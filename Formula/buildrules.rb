class Buildrules < Formula
  desc "Hermetic Buck2 rules and toolchains"
  homepage "https://buildrules.dev"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.124/buildrules-cli-0.0.124-macos-arm64.tar.gz"
      sha256 "127ca83321828234feba07e5279143bee29cffa62d72473a2407d11f8548137b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.124/buildrules-cli-0.0.124-linux-aarch64.tar.gz"
      sha256 "d9874ee70df44eb1351889655106d71a94f1885b7a628eeba3834d0de61ec008"
    end
    on_intel do
      url "https://github.com/komira-ai/buildrules/releases/download/v0.0.124/buildrules-cli-0.0.124-linux-x86_64.tar.gz"
      sha256 "16bccf768aa03f11e618566f1e6a2bf83d7cb4f26734583f4b91abbf129fa7f8"
    end
  end

  def install
    bin.install "buildrules"
  end

  test do
    assert_match "buildrules #{version}", shell_output("#{bin}/buildrules --version")
  end
end
