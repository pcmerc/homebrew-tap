# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.47: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.47"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.47/local-athena_0.23.47_darwin_arm64.tar.gz"
      sha256 "f5d8f4f2aa6a8a330ecce577d3c572c47d53b6492303bf46dd430266fb9a13d7"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.47/local-athena_0.23.47_darwin_amd64.tar.gz"
      sha256 "e5aa65c91c48d8970804ded5583ebc404a61955f2e736b7b98095e7aa1298244"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.47/local-athena_0.23.47_linux_arm64.tar.gz"
      sha256 "171619784757883bb89d1afcb1e81729ebb14d71ff242cd0e466872bff0e0e8b"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.47/local-athena_0.23.47_linux_amd64.tar.gz"
      sha256 "16f5038bfb8e1488d906daa2b02addd835cc997b243f54ff64571fb1afe7c873"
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
