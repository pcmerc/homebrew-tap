# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.35: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.35"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.35/local-athena_0.23.35_darwin_arm64.tar.gz"
      sha256 "d384b8b8bfbe21ebeda567909a399aa7328c9e538d7e9541bc29694a8f7be25e"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.35/local-athena_0.23.35_darwin_amd64.tar.gz"
      sha256 "9c5fb9333ed67089fac187880f9c294bc7813577cda5044329b39bba1e315c9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.35/local-athena_0.23.35_linux_arm64.tar.gz"
      sha256 "deb6f2297fa65bfa0c27cf710b145b4983a5fe644e959afb680af9500dd883d5"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.35/local-athena_0.23.35_linux_amd64.tar.gz"
      sha256 "7ddd986df952fe74119032ebf3e9998c47049f5314b7c0a09233d5ca11a4d767"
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
