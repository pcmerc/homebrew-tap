# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.63: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.63"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.63/local-athena_0.23.63_darwin_arm64.tar.gz"
      sha256 "5d9faf5b72a229506748d1f6a69535a4b0ace44321a4654ae35a2fc7d26f90fb"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.63/local-athena_0.23.63_darwin_amd64.tar.gz"
      sha256 "d55a3145fbea4a6144b1d6c064476613302f2397809306a57a73e1792acd71c3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.63/local-athena_0.23.63_linux_arm64.tar.gz"
      sha256 "f613b843a1beb09eca89a9a33d8da58a8b48989720b7878cfa3faee57a9327b5"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.63/local-athena_0.23.63_linux_amd64.tar.gz"
      sha256 "58c974cab0f2967e8adbb34381363f58dbb7b6d934e44814c568d512b3ae6584"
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
