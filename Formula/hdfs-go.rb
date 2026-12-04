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
      url "https://github.com/wgzhao/hdfs/releases/download/v2.9.0/gohdfs-v2.9.0-darwin-arm64.tar.gz"
      sha256 "00bbb644e57e764a2108e0591431b80c634ac552c79dd936d404f6762ec6d951"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.9.0/gohdfs-v2.9.0-darwin-amd64.tar.gz"
      sha256 "fdeb5002e83a4f4780e49e03bb26d4a8124f778a230c35e9d7a9a4f6b57941a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.9.0/gohdfs-v2.9.0-linux-arm64.tar.gz"
      sha256 "96432ce0c3d89d20020aa7264d6846f259a5251be8ed86eba18ef50bfeda2cda"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.9.0/gohdfs-v2.9.0-linux-amd64.tar.gz"
      sha256 "d41973869005e5ee8d62f0bd300aa359d3ce65764ea5eb2e568b5b3f385e1e77"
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
