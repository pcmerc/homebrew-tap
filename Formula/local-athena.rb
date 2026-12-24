# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.36: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.36"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.36/local-athena_0.23.36_darwin_arm64.tar.gz"
      sha256 "b73784011a88d1b7243eaac4ce37174a55452b0143d50ddf4db9462ade302b3f"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.36/local-athena_0.23.36_darwin_amd64.tar.gz"
      sha256 "ade0b02493be00ebc125bfd3b3c5e681a170b5f4ab24c3b7022f54fd2eda6b95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.36/local-athena_0.23.36_linux_arm64.tar.gz"
      sha256 "b4c2b9bd3a7808b21220d73b8e45164e8d1f0cbc518178310b943133aff47512"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.36/local-athena_0.23.36_linux_amd64.tar.gz"
      sha256 "be39100c387e12ef90be8873eaaa905d319a3f45b0ec399224f6823b47b29a26"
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
