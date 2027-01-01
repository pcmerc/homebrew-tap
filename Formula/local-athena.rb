# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.67: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.67"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.67/local-athena_0.23.67_darwin_arm64.tar.gz"
      sha256 "ee02d0c15a7922d1897a82932fee124b2eac3531b8c8b9e763309c8dfc52b188"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.67/local-athena_0.23.67_darwin_amd64.tar.gz"
      sha256 "a58513810235059cc67eaf0be18b07055f8ad06887b7ee6cf82e9b8a7382dfe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.67/local-athena_0.23.67_linux_arm64.tar.gz"
      sha256 "92e08e7d12b754427d34b47a049936f78b240a1847cbd32ed0b20445f80f78fa"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.67/local-athena_0.23.67_linux_amd64.tar.gz"
      sha256 "ae416657f61c08fb0aaf86ac30961eed6841f671a8d9b6899ffda6adb608c580"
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
