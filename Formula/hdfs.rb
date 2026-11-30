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
      url "https://github.com/wgzhao/hdfs/releases/download/v2.6.0/gohdfs-v2.6.0-darwin-arm64.tar.gz"
      sha256 "f9271ef2775081a3261d6155a1470cb76c58c2fb7abf000d21461d8c9b26a755"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.6.0/gohdfs-v2.6.0-darwin-amd64.tar.gz"
      sha256 "e21018d2d339be8e4a21a50cd120c973da4e00db56abac23b583c1420a9d9394"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.6.0/gohdfs-v2.6.0-linux-arm64.tar.gz"
      sha256 "8b0673cde25d4f4948f6f27eee31019dc27b7c8964022ac3cb7191398f75609f"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.6.0/gohdfs-v2.6.0-linux-amd64.tar.gz"
      sha256 "33578fea42b0270b24ab0b5d19c5609b81ddf8bcf557895a6444dec3a0c5f831"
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
