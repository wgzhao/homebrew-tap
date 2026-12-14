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
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.1/mongo-go_v0.5.1_darwin_arm64.tar.gz"
      sha256 "035f0e9252951e1c6ce27f06cc11c32861dc820c19bddbfa3809ca3bcd78d54a"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.1/mongo-go_v0.5.1_darwin_amd64.tar.gz"
      sha256 "ae3cbd237193ccbb8728be2c33828bf82d62311e8c4f3a96b8c54a0856c98fe5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.1/mongo-go_v0.5.1_linux_arm64.tar.gz"
      sha256 "19147900dc840f60bfc82ff82d7bb2003c7155f39f29bf1d64adb5f17cfd7db8"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.1/mongo-go_v0.5.1_linux_amd64.tar.gz"
      sha256 "d853c06afd0aeeb7939429d6f2741b9c571f6595266c133a37c9d369260f3456"
    end
  end

  def install
    bin.install "mongo-go"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongo-go --version")
  end
end
