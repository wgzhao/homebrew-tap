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
      url "https://github.com/wgzhao/lingbox/releases/download/v0.16.0/lingbox-macos-arm64"
      sha256 "e7ce765707374ab92bb01d57226f2ceb5a00e28f1ebc25b5f55590db5038460a"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.16.0/lingbox-macos-x86-64"
      sha256 "414380d92ead38b576115ca9db84f54abdf05ce8ea601d838f0345f29b9674ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.16.0/lingbox-linux-arm64"
      sha256 "dcd1a1a5e1e79c2020c616c10a47f15c921eda15ed72e3c8967912fa86431fd2"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.16.0/lingbox-linux-x86-64"
      sha256 "b1669aa2856efa0e74b6d62ed6900ee8bf3e0540400a8c2a19f29605fb0b18f2"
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
