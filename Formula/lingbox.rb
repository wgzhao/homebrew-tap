class Lingbox < Formula
  desc "Cross-platform CLI toolbox for developers"
  homepage "https://github.com/wgzhao/ling-box"
  license "Apache-2.0"

  # Prebuilt static binaries from GitHub Releases, so no Go toolchain or
  # module downloads are needed on the client. The codebase is pure Go
  # (built with CGO_ENABLED=0 in .github/workflows/release.yml), so these
  # are self-contained and have no runtime dependencies.
  on_macos do
    on_arm do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.0/lingbox-macos-arm64"
      sha256 "0c2669ecd1548970b5c518f16c6a81b04a2e8a8c6b1007447f10713b87903d7d"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.0/lingbox-macos-x86-64"
      sha256 "706f7cfb434b9b8deb000078a9204a5f8599ffc0412964d5327c60664f3eebc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.0/lingbox-linux-arm64"
      sha256 "b6f362962aa000aab0460eda5e01fa9b3afde1e97b46e3f2d1802247413c4bbe"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.0/lingbox-linux-x86-64"
      sha256 "d0a96ca888187fa6fae8cf41c25439baa6512bbf69dc49eea2c7deab44d6e7f7"
    end
  end

  def install
    bin.install cached_download => "lingbox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingbox --version")
  end
end
