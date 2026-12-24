# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.41: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.41"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.41/local-athena_0.23.41_darwin_arm64.tar.gz"
      sha256 "d64f9f5e1bb55a801890df1f305b6582c2e62069dd4d2e8cc247f67b70839be5"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.41/local-athena_0.23.41_darwin_amd64.tar.gz"
      sha256 "34e102efe5247ca36bd3948dc800eb7686c59396f8c5f85f2d60f8c770cc3cce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.41/local-athena_0.23.41_linux_arm64.tar.gz"
      sha256 "d640741ff493784e21ce34d48c30d8bf63c2795f17be87ef370cdb4194189189"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.41/local-athena_0.23.41_linux_amd64.tar.gz"
      sha256 "378452eae7e1aa3aa2537822487484ef6cd8e548037235af4e4fb9aa1e383795"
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
