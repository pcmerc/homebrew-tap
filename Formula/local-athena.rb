# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.31: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.31"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.31/local-athena_0.23.31_darwin_arm64.tar.gz"
      sha256 "7503a0a8c59f33950555052dad94c4a274e019eef4163ab6ecc34f185a0a28e9"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.31/local-athena_0.23.31_darwin_amd64.tar.gz"
      sha256 "260d58faf1fcb980a68cb7c8d946ed661564554b2d73e32a38c82feabe288351"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.31/local-athena_0.23.31_linux_arm64.tar.gz"
      sha256 "350e22b3bb35e1910d6328389208596329b4c0cb419ebe4e34abc83a8be4d5d5"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.31/local-athena_0.23.31_linux_amd64.tar.gz"
      sha256 "86d8250b5f365539aebdb502000c9f639452f95a2a66a2c510be0b54b1accde4"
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
