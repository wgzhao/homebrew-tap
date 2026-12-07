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
      url "https://github.com/wgzhao/hdfs/releases/download/v2.11.0/gohdfs-v2.11.0-darwin-arm64.tar.gz"
      sha256 "f5e623afe93f48992b9ec6d906407b1c6a2da04f2edefe01777c97a633a727c4"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.11.0/gohdfs-v2.11.0-darwin-amd64.tar.gz"
      sha256 "222011aec1d45d244b0c70f5724d9f2a537de7598b5dc21d24cad9117b11cd5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.11.0/gohdfs-v2.11.0-linux-arm64.tar.gz"
      sha256 "a5877c835b4e1c4208655a663136397eae8d0e91964073ba46de9d1d8a5b1ddf"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.11.0/gohdfs-v2.11.0-linux-amd64.tar.gz"
      sha256 "717ef17c7c6c24103ea0c28e2a757f6c27cf29f9e03521f83eebf3ea44e6dca7"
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
