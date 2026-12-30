# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.53: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.53"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.53/local-athena_0.23.53_darwin_arm64.tar.gz"
      sha256 "2ce806016574619c62c30af892d6049ffd8c47fc12564092fbbadaa4acaa0d60"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.53/local-athena_0.23.53_darwin_amd64.tar.gz"
      sha256 "f395c9b10e0f2bd5f20bc9b1809221dac502c80adc66644cca3e3bf41bc559bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.53/local-athena_0.23.53_linux_arm64.tar.gz"
      sha256 "5ac91fc8a70c95c89f761c838a60911e10e478f88137cedcbe6a4598e0b1b3d7"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.53/local-athena_0.23.53_linux_amd64.tar.gz"
      sha256 "8451df8f853e9d3074a530a0bf18ad4703372f5c73d311882d0ecdfb09efda05"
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
