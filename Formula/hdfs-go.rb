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
      url "https://github.com/wgzhao/hdfs/releases/download/v2.13.0/gohdfs-v2.13.0-darwin-arm64.tar.gz"
      sha256 "2eaab9a91153d26ccffd837d61e70f0070597386a585dc3dfe9edcaa57c783f8"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.13.0/gohdfs-v2.13.0-darwin-amd64.tar.gz"
      sha256 "fbff7a02e9541f700c8338bea9e5d2dfd4433801c7bafec4a990a583f7f2a99f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.13.0/gohdfs-v2.13.0-linux-arm64.tar.gz"
      sha256 "9047bedf9e9cbc5aa0c74dadbca0d9e62aece3f5796f48423c9ce9a08da84260"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.13.0/gohdfs-v2.13.0-linux-amd64.tar.gz"
      sha256 "a5ef45257a81adca6d8baba891c64aec355f8f49f7c6b63ccb56c1e9a203285f"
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
