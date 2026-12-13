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
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.0/mongo-go_v0.5.0_darwin_arm64.tar.gz"
      sha256 "42c09172ed3be473d1873f461c2ba3613749c16d2c5b33c85ee109676d688534"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.0/mongo-go_v0.5.0_darwin_amd64.tar.gz"
      sha256 "7150c858418101fbbe18bd47ed6cc555e938961398bd2b1a4827a83bdc906871"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.0/mongo-go_v0.5.0_linux_arm64.tar.gz"
      sha256 "26a5520d099deb73f470cb04515d7edbc8022ae49508dda09651902094ffc1e9"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.5.0/mongo-go_v0.5.0_linux_amd64.tar.gz"
      sha256 "996f0b8d4e23356e37078d3d75f6fad2171c7744328d22f834076e5fb5ddfeef"
    end
  end

  def install
    bin.install "mongo-go"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongo-go --version")
  end
end
