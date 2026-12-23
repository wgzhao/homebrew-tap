class MongoGo < Formula
  desc "Pure-Go MongoDB shell with a built-in SQL-like query engine"
  homepage "https://github.com/wgzhao/mongo-go"
  license "MIT"

  # Prebuilt static binaries from GitHub Releases, so no Go toolchain or
  # module downloads are needed on the client. The project is pure Go and
  # release.yml builds every target with CGO_ENABLED=0, so these are
  # self-contained and have no runtime dependencies.
  on_macos do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.0.0/mongo-go_v1.0.0_darwin_arm64.tar.gz"
      sha256 "eeabfea6084ae650be76ce41712c4a1978e83d3390a18d4688f43fdbf0c31180"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.0.0/mongo-go_v1.0.0_darwin_amd64.tar.gz"
      sha256 "7aa33ef1ad41dde449cd02b109375c64149b3b3c8ff9931e76dbe26cc0fb6135"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.0.0/mongo-go_v1.0.0_linux_arm64.tar.gz"
      sha256 "d7026afec7a3cc5fef75ffaf58c000af729fb9a617328db66c1b20ee3e3cd35b"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.0.0/mongo-go_v1.0.0_linux_amd64.tar.gz"
      sha256 "d46278dffa836ae5fec4d6895969ead86b032d4940d2f8d5fde1897521ee86b1"
    end
  end

  def install
    bin.install "mongo-go"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongo-go --version")
  end
end
