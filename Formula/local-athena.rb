# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.39: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.39"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.39/local-athena_0.23.39_darwin_arm64.tar.gz"
      sha256 "1e601c96f85e850136ee8d4ffc678338d9383badfe584fa2c0b8b994d628c710"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.39/local-athena_0.23.39_darwin_amd64.tar.gz"
      sha256 "a1d42c88355b503af09c6e984a259ce75c63a32f87a3f8a6ed1f9fb7763bff53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.39/local-athena_0.23.39_linux_arm64.tar.gz"
      sha256 "2b1c7cc6c0aea8744689d757344cbb1f80a807db5e5e64a897fd6542620daf01"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.39/local-athena_0.23.39_linux_amd64.tar.gz"
      sha256 "3dac258818412df3fa7cb3e00668ab5d6da67a6bb43d1389a868eec08ebc0a5b"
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
