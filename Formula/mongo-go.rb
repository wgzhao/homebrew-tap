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
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.6.0/mongo-go_v0.6.0_darwin_arm64.tar.gz"
      sha256 "bb9755baf66a3d0164ebb8aaef6fc906644f360b031a113e918e70f03c918112"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.6.0/mongo-go_v0.6.0_darwin_amd64.tar.gz"
      sha256 "7b7700a5fa65330dccc9c711cb96ca63e91980aa934929d8f06b11f623dcb5e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.6.0/mongo-go_v0.6.0_linux_arm64.tar.gz"
      sha256 "930870c50f78265650dec5d786f379432aabddfc70bc6ccfaca15956121371b7"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.6.0/mongo-go_v0.6.0_linux_amd64.tar.gz"
      sha256 "6ddc0bee32c62393bb3eefd532531ef20c7afe2162a3256cf153bd1733feb464"
    end
  end

  def install
    bin.install "mongo-go"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongo-go --version")
  end
end
