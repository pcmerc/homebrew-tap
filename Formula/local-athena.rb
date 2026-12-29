# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.43: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.43"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.43/local-athena_0.23.43_darwin_arm64.tar.gz"
      sha256 "7e7a4d17e8b7e2e2b618f709157f4ed77655d3be13d533f76bbeec4d28793e84"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.43/local-athena_0.23.43_darwin_amd64.tar.gz"
      sha256 "14310d6120f16576637b8ab185f82834e9b225227b6a79d9a133b913a23b678b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.43/local-athena_0.23.43_linux_arm64.tar.gz"
      sha256 "19cbd6ae0fce70e1db9d36354a15d298b51131305946d94b8e867f36a1dadb6c"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.43/local-athena_0.23.43_linux_amd64.tar.gz"
      sha256 "e801f0878ac02d7699aaa60b51b56215ff589649e8fa7fe7b454f2593d93b3c5"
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
