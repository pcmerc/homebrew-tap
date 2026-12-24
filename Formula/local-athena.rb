# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.37: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.37"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.37/local-athena_0.23.37_darwin_arm64.tar.gz"
      sha256 "751f845dc0de2a14893856c3a9a66d4ec8cbdac804333f0ad1eac4a31816288c"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.37/local-athena_0.23.37_darwin_amd64.tar.gz"
      sha256 "d56479b5145cfa196c63bbe2f015607e6da9c50fcb5cf278f947c05ed1071053"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.37/local-athena_0.23.37_linux_arm64.tar.gz"
      sha256 "f41c00c3ca520ba13fe053cebba5d29b8ac44d59b421f92eb54033f643c24767"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.37/local-athena_0.23.37_linux_amd64.tar.gz"
      sha256 "f471cff90b41b4f4d38965f30b992514de69a383a88501d3163bee7f91c5a8e4"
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
