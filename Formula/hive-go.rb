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
      url "https://github.com/wgzhao/hive-go/releases/download/v0.5.0/hive-v0.5.0-darwin-arm64.tar.gz"
      sha256 "f72fbd2438dfa521ee85032c976f52537d7603f18248c96f147ec4fa89098750"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.5.0/hive-v0.5.0-darwin-amd64.tar.gz"
      sha256 "95c2bf3aa3028c7c0ce48f5e78e5e102e8452cc221c0c289301eac9270deba2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.5.0/hive-v0.5.0-linux-arm64.tar.gz"
      sha256 "61b09ee62e36c251916971bb7a7fedae54898df63911fea3f88c91831f1f4ba8"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.5.0/hive-v0.5.0-linux-amd64.tar.gz"
      sha256 "9b2af72d78732b5ea956a6218044f4e64101f8b6c87dd4ab72dbc9cab1408226"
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
