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
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.9.0/mongo-go_v0.9.0_darwin_arm64.tar.gz"
      sha256 "dfba9e2740d56e34b798f7752f00dd27ede5abfd46843de6f0aedcf7595b651a"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.9.0/mongo-go_v0.9.0_darwin_amd64.tar.gz"
      sha256 "501187a90fa5e14ba423498bdd64ffe3f9f8cd5497b35f985dab1719e115e254"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.9.0/mongo-go_v0.9.0_linux_arm64.tar.gz"
      sha256 "5983a0990d1688301d565a7877366212113a0cd1e6813f870b537a4ee39c90cc"
    end
    on_intel do
      url "https://github.com/wgzhao/mongo-go/releases/download/v0.9.0/mongo-go_v0.9.0_linux_amd64.tar.gz"
      sha256 "cc28027257c6d025d71b2f8737923ea1017510432e9f21761c1d6d34e9e7a149"
    end
  end

  def install
    bin.install "mongo-go"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mongo-go --version")
  end
end
