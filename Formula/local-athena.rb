# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.58: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.58"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.58/local-athena_0.23.58_darwin_arm64.tar.gz"
      sha256 "baa824ac4b7a4ffd6c89ce91a8abce06f4632276fdfb040e709e95d38ec31484"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.58/local-athena_0.23.58_darwin_amd64.tar.gz"
      sha256 "12e527318a761d96e26b5130058a75a06bb23009f435a2f0c26f733211712e0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.58/local-athena_0.23.58_linux_arm64.tar.gz"
      sha256 "7f67e36fa2f20eaec174ffcb5d92be58361da1333615c6576549fb15251689d1"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.58/local-athena_0.23.58_linux_amd64.tar.gz"
      sha256 "acea1fee8e4767e2096f8266ebaf608bc41e70a52601973fbb99fe8767f6d81f"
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
