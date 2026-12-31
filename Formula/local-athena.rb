# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.57: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.57"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.57/local-athena_0.23.57_darwin_arm64.tar.gz"
      sha256 "5b6294b444a2ac64351b48708db82a9b14f6e9bb79d4cd0894f0ebf85511d10f"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.57/local-athena_0.23.57_darwin_amd64.tar.gz"
      sha256 "53e3790f21ecb7b04a01b634659e85d117974dde8264f78060fbfddb6f19d116"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.57/local-athena_0.23.57_linux_arm64.tar.gz"
      sha256 "4edc3ec42cc0fca4b859ac6a513cb2b92d2fbe8e4cd6949efc165b95e123afb1"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.57/local-athena_0.23.57_linux_amd64.tar.gz"
      sha256 "6119ad885cbb773edcef7ceb840b9dc7010ce6eed2274c9ada269f01939e2b5a"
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
