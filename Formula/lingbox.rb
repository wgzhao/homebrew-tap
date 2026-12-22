class Lingbox < Formula
  desc "Cross-platform CLI toolbox for developers"
  homepage "https://github.com/wgzhao/lingbox"
  license "Apache-2.0"

  # Prebuilt static binaries from GitHub Releases, so no Go toolchain or
  # module downloads are needed on the client. The codebase is pure Go
  # (built with CGO_ENABLED=0 in .github/workflows/release.yml), so these
  # are self-contained and have no runtime dependencies.
  on_macos do
    on_arm do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.15.0/lingbox-macos-arm64"
      sha256 "f107ad6581a02533e3cea702981f938195e149ffb1c3d129fd2b84892a0d36a6"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.15.0/lingbox-macos-x86-64"
      sha256 "fad4254a31bd7a0875975937a5d8ee2046cd947952b0213c4681853036081016"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.15.0/lingbox-linux-arm64"
      sha256 "b39e0681a1f32de88f66d444b97452fa2b3552a2f41196b2544de8d575884b4e"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.15.0/lingbox-linux-x86-64"
      sha256 "b6f90e4b9e7c33becd90928ac024e50f97a8a8ec4d51b67091269ceb571ab1c0"
    end
  end

  def install
    bin.install cached_download => "lingbox"
  end

  def caveats
    <<~EOS
      To install the `lb` alias, short subcommand aliases (`lbcp`, `lbws`, ...),
      and tab completion, run:
        lingbox shell install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingbox --version")
  end
end
