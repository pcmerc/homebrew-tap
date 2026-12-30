# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.49: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.49"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.49/local-athena_0.23.49_darwin_arm64.tar.gz"
      sha256 "e0939e90d9750e6983e36d6cad94c044f6b6e93b4bb7cd912b5b2b9f411844a5"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.49/local-athena_0.23.49_darwin_amd64.tar.gz"
      sha256 "2ace65adbdea445eeb49166469d9ecacb30faa70d5391773f81723b003c10f69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.49/local-athena_0.23.49_linux_arm64.tar.gz"
      sha256 "0f18e0ac56dddd29de1a054e1e99b54b5aa8d964ef43089a711ad8d13d53edca"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.49/local-athena_0.23.49_linux_amd64.tar.gz"
      sha256 "212884e1a71a8341d4824f5bfc4f7d1717e7a9201442be7f227cdc41f4fe8c7a"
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
