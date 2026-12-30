# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.48: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.48"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.48/local-athena_0.23.48_darwin_arm64.tar.gz"
      sha256 "61b05951221ef35414502cf03029e4eefcdb2571cd057fc71074669e89254436"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.48/local-athena_0.23.48_darwin_amd64.tar.gz"
      sha256 "7075b17faaa7cbfbca2bd5736ba1c62ff006a6736f6c10e56c12a244a61028b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.48/local-athena_0.23.48_linux_arm64.tar.gz"
      sha256 "b22157f7bd41352c7f25cae812d45a74eb6c4769a96ece95896099d0e92a9886"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.48/local-athena_0.23.48_linux_amd64.tar.gz"
      sha256 "66e7b28d3ed179cb4a722dcbde2fd7060ab853e2c6776d565767edab115b27be"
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
