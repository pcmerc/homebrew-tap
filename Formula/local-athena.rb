# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.54: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.54"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.54/local-athena_0.23.54_darwin_arm64.tar.gz"
      sha256 "74fa9a01de287b8e64e4ab2d35df60442ba7c93dc5072df4dd8932cca3c1d10b"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.54/local-athena_0.23.54_darwin_amd64.tar.gz"
      sha256 "18344a5586df6ac0286bc432edf604170353d72c9fa360ef9109c903987a6963"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.54/local-athena_0.23.54_linux_arm64.tar.gz"
      sha256 "e0ee15c6978a870b2dd3a0a03f9f5f7a5744ec3178cecb5b4c574186b602e61b"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.54/local-athena_0.23.54_linux_amd64.tar.gz"
      sha256 "361decfbd49ac3d48976f4f65432201ebe51d1d84b3d3a8dc647d0278a93fd82"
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
