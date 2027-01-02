# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.72: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.72"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.72/local-athena_0.23.72_darwin_arm64.tar.gz"
      sha256 "c9922d69cdb1bb54465aca7234d0d9d4bb56dba8e5e146290652527255d94a25"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.72/local-athena_0.23.72_darwin_amd64.tar.gz"
      sha256 "8eab86a3a60732da2cd585e726f85b1e5b2fcd8fdb23398b03e3c96136af2830"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.72/local-athena_0.23.72_linux_arm64.tar.gz"
      sha256 "26d60628d3ea9e20f0e5440e14fa09bb23091618c094f866e4a9a7ca4fcd68db"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.72/local-athena_0.23.72_linux_amd64.tar.gz"
      sha256 "1d0a3562249da553ad4a92b2a6a1513c41bde4093edb4f8cbda91fdb24b0dc31"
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
