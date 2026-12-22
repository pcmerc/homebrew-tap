# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.26: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.26"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.26/local-athena_0.23.26_darwin_arm64.tar.gz"
      sha256 "7adcdbc91fa54a8d5567ea2f063b4885cb98ca060b53b5838be47f3ebaddda7d"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.26/local-athena_0.23.26_darwin_amd64.tar.gz"
      sha256 "7197534652fafe107b64c380f857b7aad4c314860d2cee50ac6388926c6f2228"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.26/local-athena_0.23.26_linux_arm64.tar.gz"
      sha256 "8ad38e238ae09b83399048488df4f0c3698aadbaf3c95de6692ab31ff6ee43bf"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.26/local-athena_0.23.26_linux_amd64.tar.gz"
      sha256 "58d2fd1f4ca16b0ad4fcfa2359f450e5f1294b35525e933e6f40a5a1fc614acc"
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
