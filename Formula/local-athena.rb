# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.68: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.68"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.68/local-athena_0.23.68_darwin_arm64.tar.gz"
      sha256 "65e1d8310fb223d52b3a06b0de12636e8e96905cd72f9bbb584313ea70fce969"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.68/local-athena_0.23.68_darwin_amd64.tar.gz"
      sha256 "dae9c7fcef8d9ea9fc586a9fa17b860ddcc1c641b940e48403e1d160aa94f9df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.68/local-athena_0.23.68_linux_arm64.tar.gz"
      sha256 "5e1b85f5339544da6de32d3e279b3e2ce44a250765eb7e06d20147fead3cbdec"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.68/local-athena_0.23.68_linux_amd64.tar.gz"
      sha256 "c8149c127c6264d6330ae32a0ad18d87a4e8539d812740c2ad7968c770fb869f"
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
