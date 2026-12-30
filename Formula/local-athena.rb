# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.51: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.51"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.51/local-athena_0.23.51_darwin_arm64.tar.gz"
      sha256 "10bb9aa6beb33b7b87bc4d1c08b61ca8bbfee3797bdd2fc389bede3833c91a45"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.51/local-athena_0.23.51_darwin_amd64.tar.gz"
      sha256 "0f7ddef0cabaf7506304f9f7b53d0b19499aaaaa5030453a797ec3ed422f1dee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.51/local-athena_0.23.51_linux_arm64.tar.gz"
      sha256 "5a1dbd8fd23f4d4bd97f27ebbbc02099e5515a497a33e730a61dde42dca37efd"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.51/local-athena_0.23.51_linux_amd64.tar.gz"
      sha256 "4b63f6de73bf810151726de2612719f4e4bc208c337b82f3713c0c2d4a51267d"
    end
  end

  def install
    bin.install "local-athena"
    doc.install "README.md", "LICENSE", "LICENSE-uap-core"
  end

  test do
    assert_equal "local-athena v#{version}", shell_output("#{bin}/local-athena version").strip
  end
end
