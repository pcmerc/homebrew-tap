# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.22: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.22"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.22/local-athena_0.23.22_darwin_arm64.tar.gz"
      sha256 "a8dc1000b588b678b36dce4f89386b29ebf704f6241262117b7ec4b896a98679"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.22/local-athena_0.23.22_darwin_amd64.tar.gz"
      sha256 "789259b7543dc071068baafeb67b2d83472b11ff5a46ee5f60413253bfa730ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.22/local-athena_0.23.22_linux_arm64.tar.gz"
      sha256 "9e153ca7d362f9cb6f8dca6cace1e936db299b31c2d4341dea810553d2b9a016"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.22/local-athena_0.23.22_linux_amd64.tar.gz"
      sha256 "a14b8aeb7e80aa917aa4972bab7b270fc4bcf3e90c9caea7d04afb6c69ef41f0"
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
