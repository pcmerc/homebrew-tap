# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.30: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.30"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.30/local-athena_0.23.30_darwin_arm64.tar.gz"
      sha256 "2a37ef1df6de7e2165ae083d501c915b70430624b0c564a92784468c16c330ad"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.30/local-athena_0.23.30_darwin_amd64.tar.gz"
      sha256 "b12b707ae0c07139743b895a4a6bd711d29733410f4c17e83289fad910879623"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.30/local-athena_0.23.30_linux_arm64.tar.gz"
      sha256 "dda3de497f08c461428ef15bc8b3b7199f8c4883eadb0930617c8715c047c0ea"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.30/local-athena_0.23.30_linux_amd64.tar.gz"
      sha256 "a23a2692522d22597ea0405152e7f901a872b0b7c178d5da22dc158bcbb65549"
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
