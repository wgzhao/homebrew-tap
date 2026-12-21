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
      url "https://github.com/wgzhao/lingbox/releases/download/v0.14.0/lingbox-macos-arm64"
      sha256 "e7502b68e28405f25f6fe0689b1060c083357480d509b3e396789868f84c39ac"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.14.0/lingbox-macos-x86-64"
      sha256 "db45bcee4654615f759e34cb311dea83282f3def0a50f87548aee28dc3cd9c1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.14.0/lingbox-linux-arm64"
      sha256 "cb8447152301e8244bc94a81c34712d4751bafa2bae5c837ce5199c95ac29fb2"
    end
    on_intel do
      url "https://github.com/wgzhao/lingbox/releases/download/v0.14.0/lingbox-linux-x86-64"
      sha256 "1b4815baf0266f130ecf2eea04602efb76f46ef45148b2a97861b24aac82c925"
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
