class HdfsGo < Formula
  desc "Native HDFS client and command-line tool"
  homepage "https://github.com/wgzhao/hdfs"
  license "MIT"

  # Prebuilt static binaries from GitHub Releases, so no Go toolchain or
  # module downloads are needed on the client. The project is pure Go and
  # release.yml builds every target with CGO_ENABLED=0, so these are
  # self-contained and have no runtime dependencies.
  on_macos do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.10.0/gohdfs-v2.10.0-darwin-arm64.tar.gz"
      sha256 "010eec63ccac9b8fd3891e200f0d89202ba5282842be696dd46b24a1ad52af67"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.10.0/gohdfs-v2.10.0-darwin-amd64.tar.gz"
      sha256 "e9ed5221f7533256927a55593115f78b731aff4de1df6b8559c08d36721ffe55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.10.0/gohdfs-v2.10.0-linux-arm64.tar.gz"
      sha256 "b8881712419d0aab8acf27daed2618c65a9faef54b9abdecb87326005df093e8"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.10.0/gohdfs-v2.10.0-linux-amd64.tar.gz"
      sha256 "685ddc85482931ac3b0724452d9a7e1b67caa0885326786db09bcb8014d659cd"
    end
  end

  def install
    bin.install "hdfs"
    bash_completion.install "bash_completion" => "hdfs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hdfs --version")
  end
end
