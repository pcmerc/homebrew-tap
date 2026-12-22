# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.23: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.23"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.23/local-athena_0.23.23_darwin_arm64.tar.gz"
      sha256 "1d81be971d0ed97b6984fa9ac5c023ba31ac69b614e7721cee2017d561f9addf"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.23/local-athena_0.23.23_darwin_amd64.tar.gz"
      sha256 "405ecefe416c1f29b3d64325e40e26f9cb246e92e0d6c351ab5a63f16b16ce50"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.23/local-athena_0.23.23_linux_arm64.tar.gz"
      sha256 "4b4be3d3112dc3ac8f1c1a7d5b83dd46ab36ad0eb652064c0d9b68b9c209ddd5"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.23/local-athena_0.23.23_linux_amd64.tar.gz"
      sha256 "55a3b15fb21f484f03d3a89365495ff5166b91d8e882c72149b3d0a9e470d93f"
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
