# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.44: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.44"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.44/local-athena_0.23.44_darwin_arm64.tar.gz"
      sha256 "6eea7b1a5f422aa2828b85d3b94fe64e98ace0fc9ce052d22fb461c85b2d58f3"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.44/local-athena_0.23.44_darwin_amd64.tar.gz"
      sha256 "1509644891318b771a9922b9e1b918f35c0394af25a213facc7a70fe3d7aa1d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.44/local-athena_0.23.44_linux_arm64.tar.gz"
      sha256 "fa900619fcd051033b7ddc632e50bfd35d26b479a6b5e539363d459dbd06de67"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.44/local-athena_0.23.44_linux_amd64.tar.gz"
      sha256 "a7f9d9948615e6011e7ced0d4dd5c65d4bdc78b7b977157ca667901927b936b2"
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
