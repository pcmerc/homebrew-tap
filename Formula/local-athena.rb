# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.28: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.28"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.28/local-athena_0.23.28_darwin_arm64.tar.gz"
      sha256 "a4ab533095146a1f5ed42fbf7abc70fe14ffb0a350e754ee0c0bf948cc3ff5eb"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.28/local-athena_0.23.28_darwin_amd64.tar.gz"
      sha256 "cbedf78acbfa18b8848fedc3c06a44462d57484b51acfeee9d5d544ec2b64e81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.28/local-athena_0.23.28_linux_arm64.tar.gz"
      sha256 "63ff90593d3a7f405457b01a9c3543d3d0d79d6ef71a06c2167bb4df860655f1"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.28/local-athena_0.23.28_linux_amd64.tar.gz"
      sha256 "d00ba1f6399ebc3a8f6183065fee0d3c8a6145b441d189eaba0401201ab8eafc"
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
