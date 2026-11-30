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
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.1/lingbox-macos-arm64"
      sha256 "4f63ac2838ae9b16499dc6ca73f4fe7a1c0c014a1e884a8c7e37e75b5bb81ea5"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.1/lingbox-macos-x86-64"
      sha256 "d21c881af36cab0724dbf95e480c5d6531ed050367d6d8e64001a0c63da807ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.1/lingbox-linux-arm64"
      sha256 "dfbd0cea9483279cedd7f82e6ecb719704fcfb0b6d40a9eb08feb6a2f0cb5676"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.13.1/lingbox-linux-x86-64"
      sha256 "f85a9f24381907158dfc47ed22a85ab12c2240f70211aea642520312366b4c74"
    end
  end

  def install
    bin.install cached_download => "lingbox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingbox --version")
  end
end
