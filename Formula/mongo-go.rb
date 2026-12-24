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
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.1.0/mongo-go_v1.1.0_darwin_arm64.tar.gz"
      sha256 "99ad709d95c96b90ba36232b250ad23b6052771b8f741e76fa2b427fd91ad871"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.1.0/mongo-go_v1.1.0_darwin_amd64.tar.gz"
      sha256 "6688771f75755ed682947b07400ef3160e8e7f87db48e003e334f2a5fa041f20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.1.0/mongo-go_v1.1.0_linux_arm64.tar.gz"
      sha256 "6ba494214ac3a522634c46ff857a1bf5842d55c63ce9a6e02c42b735675f3a80"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v1.1.0/mongo-go_v1.1.0_linux_amd64.tar.gz"
      sha256 "0acb691eae3689ea59a1f2990c6b30322ada810931e3a00a7d1d3e39e8f181f2"
    end
  end

  def install
    bin.install "mongo-go"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongo-go --version")
  end
end
