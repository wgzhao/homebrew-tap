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
      url "https://github.com/wgzhao/ling-box/releases/download/v0.12.0/lingbox-macos-arm64"
      sha256 "a6bb75da9632e16901d19ca883bd96fb7e1ce759fc66dafc4cf09451fa819f22"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.12.0/lingbox-macos-x86-64"
      sha256 "fe4ea5ee9bda9458a2a2060d4dd946ce305ad6b5b0ec0cec4b26e91819fe2037"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.12.0/lingbox-linux-arm64"
      sha256 "50ef004c139348138645e5fdae9af2e06a83f4d918ce8af73a8c44bf58499556"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.12.0/lingbox-linux-x86-64"
      sha256 "6db6b38b4c2ba36ed346a8d6a6e34d119c9c7e540645365789e2c793a5c11aa2"
    end
  end

  def install
    bin.install cached_download => "lingbox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingbox --version")
  end
end
