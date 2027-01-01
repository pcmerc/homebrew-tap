# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.60: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.60"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.60/local-athena_0.23.60_darwin_arm64.tar.gz"
      sha256 "03973ac9543524adb1712ffb02c165a1af8cb7621b5480fcc9f599b7c49028d4"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.60/local-athena_0.23.60_darwin_amd64.tar.gz"
      sha256 "2b3273ea2aba96379633a10ebb095ea62a83cf282031e3e6a9a48ec3ed208e1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.60/local-athena_0.23.60_linux_arm64.tar.gz"
      sha256 "32ab149568f6e5649d5328b5b75abea7911d86c501eb2a1a31ad41eac9bf3cf8"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.60/local-athena_0.23.60_linux_amd64.tar.gz"
      sha256 "7092791e42d0aca80d70956c37eb02581beb2d028cdf438688b24bd8191e003f"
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
