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
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.8.0/mongo-go_v0.8.0_darwin_arm64.tar.gz"
      sha256 "8c6796416e955170154813aa25d8d5923b30e03960f3e244af4feb4c51a1f8cb"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.8.0/mongo-go_v0.8.0_darwin_amd64.tar.gz"
      sha256 "eb88b7ccb1c0f987eeb0cba504b2d3dc7203b7915d50b13beb4c3c1b950d31ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.8.0/mongo-go_v0.8.0_linux_arm64.tar.gz"
      sha256 "16755860252b3f2d5420a7312b05d9f9e8723b3c21ecbcf7a3931ce08a450172"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.8.0/mongo-go_v0.8.0_linux_amd64.tar.gz"
      sha256 "f4153de504aeca466fe220003f88b826e01e5efffb95345a099c04240c1291d6"
    end
  end

  def install
    bin.install "mongo-go"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongo-go --version")
  end
end
