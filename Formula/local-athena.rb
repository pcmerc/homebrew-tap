# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.18: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.18"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.18/local-athena_0.23.18_darwin_arm64.tar.gz"
      sha256 "d470188954c77cad6dc0221ddc6d8225552ffd894fa17f5c89e36d32f8f5d744"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.18/local-athena_0.23.18_darwin_amd64.tar.gz"
      sha256 "6817e69665b5ee1afd1fbe31cc44fefde2f295d3e54bf617483ce5b07caa55d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.18/local-athena_0.23.18_linux_arm64.tar.gz"
      sha256 "ec65e859dd825324d824fc225552c986abe57f73c822b68ef1cce588514effab"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.18/local-athena_0.23.18_linux_amd64.tar.gz"
      sha256 "505037f65a29428e67bcc29c635c795e1a4cdf336b7163fdcfbddcd458bde38b"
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
