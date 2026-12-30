# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.50: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.50"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.50/local-athena_0.23.50_darwin_arm64.tar.gz"
      sha256 "fd12a67463570d3cf4fef8ab6ab885c40e138028b26b4b4ae87131d1523605c7"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.50/local-athena_0.23.50_darwin_amd64.tar.gz"
      sha256 "63901805e2e656ab02d336c787ac5f19fa40bc9a27d554e294abca3ac795de42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.50/local-athena_0.23.50_linux_arm64.tar.gz"
      sha256 "259b0c7800d88c7fe9e1e8392cba48df4e0a451be0d1a5db7c208a52b7bc2821"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.50/local-athena_0.23.50_linux_amd64.tar.gz"
      sha256 "a7c25582fc0030fcfa94c9757913ab9c5a60eee891b0e58b09cc3d0f44cd7608"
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
