# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.56: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.56"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.56/local-athena_0.23.56_darwin_arm64.tar.gz"
      sha256 "c67f9167fde56d7c8b4815c37eb65c5d59bd33e24f703978eb1115926d14a973"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.56/local-athena_0.23.56_darwin_amd64.tar.gz"
      sha256 "407346fd34c43230bfe9bb7ae2afb90792d9db9afe75275648b83403ac435cd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.56/local-athena_0.23.56_linux_arm64.tar.gz"
      sha256 "8fb7932350f7a79beeabbbc44bcc50c67b28b84f8ceba0962908829a7a126fbe"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.56/local-athena_0.23.56_linux_amd64.tar.gz"
      sha256 "3aaf6c89026ce0e834abd94b2b985e7691e3e10524c374bad78d609004c53650"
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
