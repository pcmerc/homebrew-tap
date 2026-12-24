# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.38: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.38"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.38/local-athena_0.23.38_darwin_arm64.tar.gz"
      sha256 "799627d1b7fb2c1a75fd4162396710f9e2df543969d255b24282c7f87e77e1eb"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.38/local-athena_0.23.38_darwin_amd64.tar.gz"
      sha256 "c1ac6ac73e0ab7cbf7cc2f74dcb80f04faf8d6945c33e104d37cb6a25e38f1a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.38/local-athena_0.23.38_linux_arm64.tar.gz"
      sha256 "def611c177fbd1d802b8ea4ab62e619108a303db0af91cc98bd077ee10937323"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.38/local-athena_0.23.38_linux_amd64.tar.gz"
      sha256 "9a88f66d85103c6b4a4db46fd891bca29ff12a19edcae1919a67f711b6d67cdd"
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
