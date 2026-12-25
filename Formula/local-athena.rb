# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.42: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.42"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.42/local-athena_0.23.42_darwin_arm64.tar.gz"
      sha256 "12b17f67f4093285d86020e98f77d0099ebef05c1a7285173ce06fca80430098"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.42/local-athena_0.23.42_darwin_amd64.tar.gz"
      sha256 "69b30921097823817bcaadb59e1ba44d947919ce9af016c5dd41c7c7acd4689c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.42/local-athena_0.23.42_linux_arm64.tar.gz"
      sha256 "93f8b333cb91806e6051f987f44ccab2bf630c6058613381296dcc6e4177574a"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.42/local-athena_0.23.42_linux_amd64.tar.gz"
      sha256 "bf6ee1c9a331f0bdc12b19295a4e7cad644baec2d6424056d671a08c72bf1288"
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
