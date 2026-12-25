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
      url "https://github.com/wgzhao/lingbox/releases/download/v0.17.0/lingbox-macos-arm64"
      sha256 "6c02f00b3c6afdefa3af87bd96114399d92f59fdaef839a34c116810b51a8a08"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.17.0/lingbox-macos-x86-64"
      sha256 "5f872fab3569a2d6b7e809c9861802770e3b1f55b6cbe632dc5b11b3031365c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.17.0/lingbox-linux-arm64"
      sha256 "a9f6e529ef52efa342dee46ba42ea7d9f638ef99280775f4f3d68dd0df1407db"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.17.0/lingbox-linux-x86-64"
      sha256 "91a7faebd4c163024e7b9aebeb310d45ac6799d5aa4841450e7ff881ca8e6f43"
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
