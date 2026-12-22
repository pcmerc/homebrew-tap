# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.20: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.20"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.20/local-athena_0.23.20_darwin_arm64.tar.gz"
      sha256 "796685e2c5a46ee5777fe8180bd555313a0cdbc56a3eee69a99aeabf1ca929cd"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.20/local-athena_0.23.20_darwin_amd64.tar.gz"
      sha256 "20123e37e49843dabf684fc7965076534d0aee57affce1d91c22054e3e173fec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.20/local-athena_0.23.20_linux_arm64.tar.gz"
      sha256 "813c7d70e0cb949ed39f8b31cfcf3c122d16a3e8842c5adecb9ab9c72fb33962"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.20/local-athena_0.23.20_linux_amd64.tar.gz"
      sha256 "5c4f351e5041372926be694d1e69d48c42b34dee927fbce2c529d687d5241d7f"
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
