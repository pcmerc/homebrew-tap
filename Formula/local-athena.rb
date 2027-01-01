# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.64: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.64"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.64/local-athena_0.23.64_darwin_arm64.tar.gz"
      sha256 "939409d66976e2bb9a42b0edd106e763df028e55e077429d27dcb3fcf0fd12d2"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.64/local-athena_0.23.64_darwin_amd64.tar.gz"
      sha256 "382204fef72ee45fc065630e66a9fb8b95f754270781a2192a88ae58bda9e2bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.64/local-athena_0.23.64_linux_arm64.tar.gz"
      sha256 "82addf430afc75f614131cc337da157aedfdcec841ab890f495a3505e2a1acd4"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.64/local-athena_0.23.64_linux_amd64.tar.gz"
      sha256 "1a754518f6fcd54855ecbe094ea59e6a10a04b7a58f8587a1e3cb97040a29d0b"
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
