# Written by local-athena's release workflow (scripts/packages.sh) for
# v0.23.34: changes made here are overwritten by the next release.
class LocalAthena < Formula
  desc "Query AWS load balancer, CloudFront, S3 and other logs with SQL, locally"
  homepage "https://github.com/pcmerc/local-athena"
  version "0.23.34"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.34/local-athena_0.23.34_darwin_arm64.tar.gz"
      sha256 "99685513e6abfbc720c4576266c757040d9ef59a817b571322237d8b5d2e1190"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.34/local-athena_0.23.34_darwin_amd64.tar.gz"
      sha256 "b4ea3b4329f158f286cf871812cc8d44f4a2296ade03185a758eef57b15b9349"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.34/local-athena_0.23.34_linux_arm64.tar.gz"
      sha256 "94a6542640492a9e47ff373428dc97bf693fdb93d8cb98d9fe0fc7a0641b7a05"
    end
    on_intel do
      url "https://github.com/pcmerc/local-athena/releases/download/v0.23.34/local-athena_0.23.34_linux_amd64.tar.gz"
      sha256 "6415a96d668e2be21018afa3fced16556e0111b112909ed1071fa03e8902e4c4"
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
