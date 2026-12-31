# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.59: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.59"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.59/local-athena_0.23.59_darwin_arm64.tar.gz"
      sha256 "db7981b38f84927926e0244474875e2a6f6fc0fd8ca4f605becd4e919adde8ed"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.59/local-athena_0.23.59_darwin_amd64.tar.gz"
      sha256 "421eb294ba77f6797d9b01dbd6ea4f3947ab04d8567a88338c9afc48468d4730"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.59/local-athena_0.23.59_linux_arm64.tar.gz"
      sha256 "a3771a7ee5f7562e844215f76a1d8ec4f2a9de4d8b9c71a4bcbf1bae759d2605"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.59/local-athena_0.23.59_linux_amd64.tar.gz"
      sha256 "d5b55a7246889c0206c49682b8fd9040c1ffe2eb6551e3ca14b4a67557f44f35"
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
