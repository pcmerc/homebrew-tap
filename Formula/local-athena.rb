# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.70: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.70"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.70/local-athena_0.23.70_darwin_arm64.tar.gz"
      sha256 "e47f595663390d0a6b07a7f3dc1c1436f28e63cb3816859d0e3a45be1d868def"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.70/local-athena_0.23.70_darwin_amd64.tar.gz"
      sha256 "593810ec057460159f4f56d98589369019994ea1591a6d341fabe24d08dd0f99"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.70/local-athena_0.23.70_linux_arm64.tar.gz"
      sha256 "cb11bed65f287c2c65e0a26c46dcb277386c75c2b05245c536ba242a5a6ab6b7"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.70/local-athena_0.23.70_linux_amd64.tar.gz"
      sha256 "390b361e10720958fbc7739bc77c027bdb69ded94f577e92bbd59cb09b15f204"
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
