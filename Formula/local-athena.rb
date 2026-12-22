# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.21: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.21"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.21/local-athena_0.23.21_darwin_arm64.tar.gz"
      sha256 "c54bd3d7175009404b5cc2b1fd7a14c24de0b16b48007db083fae3e8da5a1cf7"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.21/local-athena_0.23.21_darwin_amd64.tar.gz"
      sha256 "4b1406eb71f2d8c7ad14828534f754678d22de00528b59577508c39a5ccd3e68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.21/local-athena_0.23.21_linux_arm64.tar.gz"
      sha256 "df9c42f009b9ffd11f28505205d942effb8c001690f8ab7798d02e73302da498"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.21/local-athena_0.23.21_linux_amd64.tar.gz"
      sha256 "5a2e247f296847bccb9f4d60b8e50a042a96e010ab1de1ba549050bb03002480"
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
