# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.55: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.55"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.55/local-athena_0.23.55_darwin_arm64.tar.gz"
      sha256 "5384408e18e39ebee6ee4e9ef594b367eff85a45086c3278fc160755dd43fa22"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.55/local-athena_0.23.55_darwin_amd64.tar.gz"
      sha256 "22fd8434983cc5386283c3ce8de7c69d0d85a71db2b52d9fcab9a32012e04632"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.55/local-athena_0.23.55_linux_arm64.tar.gz"
      sha256 "66406049b276be51347385adb8afab4542a8a4a806b5173cc85bcb4976e310f6"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.55/local-athena_0.23.55_linux_amd64.tar.gz"
      sha256 "99e999075abba42a88e430695dfda6365c7374a46c2aebf5ac096f7b6f83f7bd"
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
