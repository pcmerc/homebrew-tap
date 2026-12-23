# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.29: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.29"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.29/local-athena_0.23.29_darwin_arm64.tar.gz"
      sha256 "3a2d133a890d8c956a67a0ceb0f32ae6a1337b7b05140c6a5185d8a9b9f39d19"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.29/local-athena_0.23.29_darwin_amd64.tar.gz"
      sha256 "da3389c16129d300b13eac854898f09f56ef27b9deaad03cd1391b008cadeabe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.29/local-athena_0.23.29_linux_arm64.tar.gz"
      sha256 "f03c279e5e9f6535d3b2ced446bfff3dab6432ea0881df4a640f9a90ce1898ca"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.29/local-athena_0.23.29_linux_amd64.tar.gz"
      sha256 "13915f69411603e27289deded9c44a98b82c2c670e87a6c24f4fd929426e334b"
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
