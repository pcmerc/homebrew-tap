# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.62: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.62"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.62/local-athena_0.23.62_darwin_arm64.tar.gz"
      sha256 "c19f7b2cfb7155624742223239cff6cefdaf5faba9c7aa347ba9949ea37828a4"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.62/local-athena_0.23.62_darwin_amd64.tar.gz"
      sha256 "d76df3826ac3bdfa20c50e3039291fefc61347c295f76e5c0beda06be75af093"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.62/local-athena_0.23.62_linux_arm64.tar.gz"
      sha256 "ac555261280f31740dcdc8c9d78070911f41e2695354e74f6e749eec67fe79b0"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.62/local-athena_0.23.62_linux_amd64.tar.gz"
      sha256 "571e13e34f19470318e8a148bcd83fe750410196c8d7a8bbb5a70ff9bce4bfaa"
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
