# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.52: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.52"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.52/local-athena_0.23.52_darwin_arm64.tar.gz"
      sha256 "90eebea2eb01aaff5ad0134980094a1efa33a5bbb31cd0339324ca35dd32e08a"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.52/local-athena_0.23.52_darwin_amd64.tar.gz"
      sha256 "073bea1eec524aecf240e9036f4166a82897255359dd42f1c2ee536f13350bb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.52/local-athena_0.23.52_linux_arm64.tar.gz"
      sha256 "6e572958a2764df5a93b6a69895d80151d2a7602bc6f25d0059d4ff7553d00ea"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.52/local-athena_0.23.52_linux_amd64.tar.gz"
      sha256 "f79005bd9a191588a733dbfc3ab4b6280746c0b447b156cff0c904d02871d58e"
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
