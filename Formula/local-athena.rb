# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.40: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.40"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.40/local-athena_0.23.40_darwin_arm64.tar.gz"
      sha256 "67228099d6a4f32e1662110cb401971aa525dafda5ca0a41151dbee9c288d38d"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.40/local-athena_0.23.40_darwin_amd64.tar.gz"
      sha256 "d61ce6a428074a96a2e4cb3ec9a88c29c9d076327997971f65a4d42b96ec6730"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.40/local-athena_0.23.40_linux_arm64.tar.gz"
      sha256 "4dd6ceb6f5009e3690a9962cc0e5ad1824f987b36798535248db01bf9b676df1"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.40/local-athena_0.23.40_linux_amd64.tar.gz"
      sha256 "8a05613a4150c2cc6d8be924c84e2e56a65d0f8f13d5c48b8db2a3c17381f3ea"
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
