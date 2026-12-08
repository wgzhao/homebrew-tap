class HiveGo < Formula
  desc "Pure-Go HiveServer2 client and command-line tool"
  homepage "https://github.com/wgzhao/hive-go"
  license "MIT"

  # Prebuilt static binaries from GitHub Releases, so no Go toolchain or
  # module downloads are needed on the client. The project is pure Go and
  # release.yml builds every target with CGO_ENABLED=0, so these are
  # self-contained and have no runtime dependencies.
  on_macos do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.3.0/hive-v0.3.0-darwin-arm64.tar.gz"
      sha256 "edf0ba15386312625b4fd7d02a5bb69a6df0bc4284e51dc7da3381cc96ca3c22"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.3.0/hive-v0.3.0-darwin-amd64.tar.gz"
      sha256 "b40ebbd1be793fa36cc030faae3aec3bfb645065e4f5f1d176e8ffcf5c507b72"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.3.0/hive-v0.3.0-linux-arm64.tar.gz"
      sha256 "4137dab0bf2d1944f04de56a024a0dcdd3566d0deaa5bfd3bcc8f67b5b8b45d4"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.3.0/hive-v0.3.0-linux-amd64.tar.gz"
      sha256 "5f486d259fe9caf958fbaa13fdd2c234d5867cf5ba1cb1ce68129ceaee86a7cf"
    end
  end

  def install
    bin.install "hive"
  end

  def caveats
    <<~EOS
      This formula installs the `hive` command. Homebrew core also provides
      Apache Hive as `hive`; keep only one linked at a time:
        brew unlink hive && brew link hive-go

      hive-go #{version} is a pre-1.0 public preview. Its flags and Go API may
      change without notice.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hive --version")
  end
end
