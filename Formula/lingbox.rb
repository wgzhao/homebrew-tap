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
      url "https://github.com/wgzhao/ling-box/releases/download/v0.11.0/lingbox-macos-arm64"
      sha256 "626ee72fc78580988d5a3c76b68e6718ec43573c0a781d68ed0641cdeca206e7"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.11.0/lingbox-macos-x86-64"
      sha256 "1ca43fe2d5c026668d3b191dd721832325cb0677fa2205832ada9cfe127394b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.11.0/lingbox-linux-arm64"
      sha256 "743e8bafa6616512e833586f89009d27f6248c7cc9c9fa6189e3a3a6eff9f3a5"
    end
    on_intel do
      url "https://github.com/wgzhao/ling-box/releases/download/v0.11.0/lingbox-linux-x86-64"
      sha256 "18382b7714c8d10edcfc17a30edc240d547a87462480726a9d008e6d0e75ba92"
    end
  end

  def install
    bin.install cached_download => "lingbox"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lingbox --version")
  end
end
