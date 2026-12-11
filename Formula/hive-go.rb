class HiveGo < Formula
  desc "Pure-Go HiveServer2 client and command-line tool"
  homepage "https://github.com/wgzhao/hive-go"
  license "MIT"

  # Prebuilt static binaries from GitHub Releases, so no Go toolchain or
  # module downloads are needed on the client. The project is pure Go and
  # release.yml builds every target with CGO_ENABLED=0, so these are
  # self-contained and have no runtime dependencies.
  on_macos do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.6.0/hive-v0.6.0-darwin-arm64.tar.gz"
      sha256 "f883d247a541b40327b1992c69412a76f746ba9603f82216bb0cf08fb748381e"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.6.0/hive-v0.6.0-darwin-amd64.tar.gz"
      sha256 "27498d3bbcced7d5259ece65b68f7a216ee4324aaf6b5531fe64bb30987d958e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.6.0/hive-v0.6.0-linux-arm64.tar.gz"
      sha256 "40cd1620e3fbc93a5b9cea473600b2f411472394dbe536d635f112a6ac2cece8"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.6.0/hive-v0.6.0-linux-amd64.tar.gz"
      sha256 "4130fb5336667f612a5298954180108d844c47c6af69ecb2595d03c16e9909ee"
    end
  end

  def install
    bin.install "hive"
  end

  def caveats
    <<~EOS
      This formula installs the `hive` command. Homebrew core also provides
      Apache Hive as `hive`; keep only one linked at a time:
        brew unlink hive && brew link hive-go

      hive-go #{version} is a pre-1.0 public preview. Its flags and Go API may
      change without notice.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hive --version")
  end
end
