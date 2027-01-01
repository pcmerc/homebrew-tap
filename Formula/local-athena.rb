# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.66: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.66"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.66/local-athena_0.23.66_darwin_arm64.tar.gz"
      sha256 "d32ac84053facccb66e84111c74717afaa635ad756809740ab61defec5c61dc9"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.66/local-athena_0.23.66_darwin_amd64.tar.gz"
      sha256 "7dbe125fec8c1bfd64717ac0558ea6a45d4c62746c128cf36fdca1eb72d95d20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.66/local-athena_0.23.66_linux_arm64.tar.gz"
      sha256 "cc0b6bc404bce50612c7d77694c0a6ed7ca5be1b40641f9519a88d3af175e31e"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.66/local-athena_0.23.66_linux_amd64.tar.gz"
      sha256 "c85655beee16bc9026a8a2605c2da1220a868d598d9df368644a620a303e5141"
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
