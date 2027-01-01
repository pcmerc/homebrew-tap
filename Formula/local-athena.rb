# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.61: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.61"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.61/local-athena_0.23.61_darwin_arm64.tar.gz"
      sha256 "1af21c7c74684f0781835e5935fa71112842c272108fb3f7b355525aaff5918a"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.61/local-athena_0.23.61_darwin_amd64.tar.gz"
      sha256 "70707e79694a1b47e3c8cbb9066acc8ade0664db849837e43ebbbd971fbb9b43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.61/local-athena_0.23.61_linux_arm64.tar.gz"
      sha256 "d579b050d15f3bf29da0ecc54546652fb5dc3490545be37b2ac1f86e1800c54d"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.61/local-athena_0.23.61_linux_amd64.tar.gz"
      sha256 "e3ece216ded184a2fa73479f2aa9cc2db96eb6e4e215f0bab33fa5e29c0e4f25"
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
