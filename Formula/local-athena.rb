# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.46: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.46"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.46/local-athena_0.23.46_darwin_arm64.tar.gz"
      sha256 "6f3b2304bffd436c95d67e7d0b10bf9bc853e4e15f37383f0d5548b62e715a54"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.46/local-athena_0.23.46_darwin_amd64.tar.gz"
      sha256 "35f10460c4a4858a69a2ed973abae5bb092a347a22bee8179b87dc6f5e75e594"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.46/local-athena_0.23.46_linux_arm64.tar.gz"
      sha256 "c329e2df65488f6fc77dc5c8663597199b40e0ae4ca5d366dc581d00e0b6e9b6"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.46/local-athena_0.23.46_linux_amd64.tar.gz"
      sha256 "9da55fab76fd10cd639c9ac2c6f119c0e7ecb2ea83f51f4bc7bf365cd655e871"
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
