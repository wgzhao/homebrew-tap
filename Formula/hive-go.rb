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
      url "https://github.com/wgzhao/hive-go/releases/download/v0.4.0/hive-v0.4.0-darwin-arm64.tar.gz"
      sha256 "f0e528587bb589a5f5b0b7a9895d18d56da87a7d0f01610b5bfcd2e34d03dbab"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.4.0/hive-v0.4.0-darwin-amd64.tar.gz"
      sha256 "627372a47e04675b0b5bcbe0e23ad90ced7ef0fc720a77fd8aad7ec1513b14f5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.4.0/hive-v0.4.0-linux-arm64.tar.gz"
      sha256 "118a99b110b161dbbc53d110dd21ccb626db6e8ce11887d7acd59e967b8abb5d"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.4.0/hive-v0.4.0-linux-amd64.tar.gz"
      sha256 "cc3e32477291c06e75d1d461e63022ee2eb15cc71d306e7c2e9d7a7144ab791e"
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
