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
      url "https://github.com/wgzhao/hdfs/releases/download/v2.7.0/gohdfs-v2.7.0-darwin-arm64.tar.gz"
      sha256 "46a817640baf7cf05fe0e741f9b86ab8d00bb890a76b13a8156c3a0f6e6ed72a"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.7.0/gohdfs-v2.7.0-darwin-amd64.tar.gz"
      sha256 "0287c60e0145cbec6ba47186e7797622b80562e9095789d7a51ce924c30a81dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.7.0/gohdfs-v2.7.0-linux-arm64.tar.gz"
      sha256 "2e9dd9b7c7f1bd7ad9602ba699206446d3637a341e56141dcf90b1baee304f2d"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.7.0/gohdfs-v2.7.0-linux-amd64.tar.gz"
      sha256 "d4c3d3e4ea696c69c2b84273ed754891f489253dd4211f2f5be84994f5969d24"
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
