# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.73: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.73"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.73/local-athena_0.23.73_darwin_arm64.tar.gz"
      sha256 "2548d61366a9a70f5ef85d8e4254457f1be6e350f86bef5fc41035fb324ed085"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.73/local-athena_0.23.73_darwin_amd64.tar.gz"
      sha256 "0491e1a0a629564fba5f9068e51703adbbd8c7d2965ab766ef839106c8c013bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.73/local-athena_0.23.73_linux_arm64.tar.gz"
      sha256 "0474410ad4498c1a3ec478b28b488d7fec3e275ef6f5b08c84a7a2b5c24330e4"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.73/local-athena_0.23.73_linux_amd64.tar.gz"
      sha256 "c4210507f2c5dfe77e1042636ac04f5e7c2a15d45ef29c3d980e192e12ed3156"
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
