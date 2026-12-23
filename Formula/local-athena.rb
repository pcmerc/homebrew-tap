# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.32: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.32"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.32/local-athena_0.23.32_darwin_arm64.tar.gz"
      sha256 "038a3b16db951c7f1d34ea69dbcff079a9f67bd3125e2b31f638543b9b902ff8"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.32/local-athena_0.23.32_darwin_amd64.tar.gz"
      sha256 "39e97d7d01b0b42d005a01bd7fde7c4ceb68520f753a4aac11b651a04c932e05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.32/local-athena_0.23.32_linux_arm64.tar.gz"
      sha256 "77b9b7cb61e635022ea0ed9dae2fd7fb5d94a8c5b807b389ccf2a860b1e998a3"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.32/local-athena_0.23.32_linux_amd64.tar.gz"
      sha256 "c4f4c9909a7d47f118cb9c0e51cb0dbb4befd2c4abb5ba733cbe32b35e339d44"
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
