# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.24: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.24"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.24/local-athena_0.23.24_darwin_arm64.tar.gz"
      sha256 "0b304d4fb2ae6d1ed6d6782c8eab62c47fd30ce3f762245d5a20e902e861cd81"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.24/local-athena_0.23.24_darwin_amd64.tar.gz"
      sha256 "f1f7827d49efc7b1a6d226290bf7fb78100f97b1e440ec75b3d77810a47d81b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.24/local-athena_0.23.24_linux_arm64.tar.gz"
      sha256 "6e72602074e161afa50bb5c87a8d84688d105b08772910334bb406dffb36be3e"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.24/local-athena_0.23.24_linux_amd64.tar.gz"
      sha256 "44d8b81ad1e45c2bf5845702c081676507334fd6df87c388a840d576a6b7fc1f"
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
