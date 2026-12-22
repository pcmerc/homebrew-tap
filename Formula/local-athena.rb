# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.19: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.19"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.19/local-athena_0.23.19_darwin_arm64.tar.gz"
      sha256 "61ce355eef2173d2ef1c2261df22258747738c700b5e317d3b71c96485f21d61"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.19/local-athena_0.23.19_darwin_amd64.tar.gz"
      sha256 "2060c74a82922faafc59c310022611428b53d1168b2a998330790e50c9fbcc16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.19/local-athena_0.23.19_linux_arm64.tar.gz"
      sha256 "95d9ed8623336928cfaf22852a400c996a978e125bf427b91e256d9294a464f9"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.19/local-athena_0.23.19_linux_amd64.tar.gz"
      sha256 "010a7f432a03e1d3cc09216c01dac001e1b4d92b67ac673f61bc61b5b5793c6c"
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
