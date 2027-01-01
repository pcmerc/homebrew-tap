# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.65: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.65"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.65/local-athena_0.23.65_darwin_arm64.tar.gz"
      sha256 "e58934719ae293e5597869f9edda1c41f6ed176317ddecb1544ff4f59b1ee675"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.65/local-athena_0.23.65_darwin_amd64.tar.gz"
      sha256 "a8544c6b9b411a6ae1e6aaac07540ff11d9a569632fd26c3aaf6070a72319768"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.65/local-athena_0.23.65_linux_arm64.tar.gz"
      sha256 "65db795c426cfdcdbd530c02e88b40ca55104ce15176d32a9697083281ac819d"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.65/local-athena_0.23.65_linux_amd64.tar.gz"
      sha256 "ed2c8bcc6274b0dea347ec66570c0e579b87b145486dcb91cc33cd19b26fd111"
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
