# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.25: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.25"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.25/local-athena_0.23.25_darwin_arm64.tar.gz"
      sha256 "0859d9c29cb2153bb10645c24743bc40517898758b372b51449d71d92c46048e"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.25/local-athena_0.23.25_darwin_amd64.tar.gz"
      sha256 "19961f482368be8e4a35e0f5f1910daf12a094ee05ec5793667e93c43a3b69f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.25/local-athena_0.23.25_linux_arm64.tar.gz"
      sha256 "7c145b7705624296581ccbecf8795e58b4dcf9849333a23525224857a192ddb2"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.25/local-athena_0.23.25_linux_amd64.tar.gz"
      sha256 "e3516c0b1ba9aae7304e9e2b995954ed5467ae7fdffd05c274b4afb444b66c11"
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
