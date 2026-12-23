# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.27: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.27"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.27/local-athena_0.23.27_darwin_arm64.tar.gz"
      sha256 "b918603694fd6263424048e35e81122d9a3395e60ee1c6895b56f8f3fc552f0c"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.27/local-athena_0.23.27_darwin_amd64.tar.gz"
      sha256 "026ffc84f4632a5060468954f44887450c07844015823ee117b9fd52a7f08b8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.27/local-athena_0.23.27_linux_arm64.tar.gz"
      sha256 "448e8205c457338f660cb63e30f61a9c0985609cf84e75e3274be76589b64f76"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.27/local-athena_0.23.27_linux_amd64.tar.gz"
      sha256 "d94d93b6fda2b635d1b3ce90eac41bf79f2eb3cc17fb8a46872af4a9ebec0c7a"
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
