# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.33: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.33"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.33/local-athena_0.23.33_darwin_arm64.tar.gz"
      sha256 "e0e0c94ec2e00f13ecd9adeb14a3b2985cb76074df5af674397b46d70330369e"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.33/local-athena_0.23.33_darwin_amd64.tar.gz"
      sha256 "d03132db22fe2c7a3bf6d4ccbd851483d12c5768053f0f5f7d78323cfbc19995"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.33/local-athena_0.23.33_linux_arm64.tar.gz"
      sha256 "b43761c763fc2da3885c6d04b4bc2068547b01fd3ea38b475c37618215b94a26"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.33/local-athena_0.23.33_linux_amd64.tar.gz"
      sha256 "064fa4eb65959752459c060b811cb513ee3388890374e5c11500b35901109f3a"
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
