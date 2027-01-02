# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.71: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.71"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.71/local-athena_0.23.71_darwin_arm64.tar.gz"
      sha256 "52bcd6a79ff0059c7561895cd2f2fbb17f1ce03b9820f8cba07d2cf90b2adb58"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.71/local-athena_0.23.71_darwin_amd64.tar.gz"
      sha256 "3411cff6264693f80e59799b77b9ea42be6b7987540861db3b7273c09ee13ca6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.71/local-athena_0.23.71_linux_arm64.tar.gz"
      sha256 "d1e090dd7fd81245a61e5c3990315c705242822674bc5fb1b91d8bdda27a1357"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.71/local-athena_0.23.71_linux_amd64.tar.gz"
      sha256 "cc8d2ed72365abfc0efac0b4cd1e0b3cabcf33762f1ffa46bc4555553831d0be"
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
