# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.45: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.45"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.45/local-athena_0.23.45_darwin_arm64.tar.gz"
      sha256 "75bfc28dacb18e1d5b37e030258a7fb509592aeddc07e57f764462cfe226961a"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.45/local-athena_0.23.45_darwin_amd64.tar.gz"
      sha256 "e1707e7817af80cb52db900d6832a1ce6445e1a9a6528d8194719e60d43388a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.45/local-athena_0.23.45_linux_arm64.tar.gz"
      sha256 "aa4bc7a3348739d902719d754921759019ade010d8c8c75796734cc0fccf0a76"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.45/local-athena_0.23.45_linux_amd64.tar.gz"
      sha256 "3cae246961cc3e1b0c63cff8e49fef75d60e685b2bedf35983e141aa4a2c6e49"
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
