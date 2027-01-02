# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.69: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.69"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.69/local-athena_0.23.69_darwin_arm64.tar.gz"
      sha256 "86d84b79ec8ba29af3403f6ae14ac361e9906ca8c51fec46a86572d9e26b3e27"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.69/local-athena_0.23.69_darwin_amd64.tar.gz"
      sha256 "5eb1e84e2fdc12f6bed547044729cfc3ce34db5d1678a36654d74136d4c84ac6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.69/local-athena_0.23.69_linux_arm64.tar.gz"
      sha256 "a9a02203d18010b565f2300f45c1f7c613aa0941cf3dababd3fd26b9637f9a5c"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.69/local-athena_0.23.69_linux_amd64.tar.gz"
      sha256 "39677b55f2400fa0398271b35d7d274de4ca718f40c40395e592199479b8994f"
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
