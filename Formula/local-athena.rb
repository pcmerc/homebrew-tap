# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.17: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.17"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.17/local-athena_0.23.17_darwin_arm64.tar.gz"
      sha256 "abdebda38bdee6d3acaad2761325d0cc353a2f961da73f040102f99a35f8d182"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.17/local-athena_0.23.17_darwin_amd64.tar.gz"
      sha256 "926dfb1ae3680e384a7172f3699812579da5777c76f10aef99ce1688feb00afa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.17/local-athena_0.23.17_linux_arm64.tar.gz"
      sha256 "e60c46c0b88624f44c5a17eabd2cc043f576c920a1fde20037805349d38a1207"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.17/local-athena_0.23.17_linux_amd64.tar.gz"
      sha256 "cc27cee1469b03b48dbe83ff39de0c1b289f59608030cf6ff82807bbc41ce83e"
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
