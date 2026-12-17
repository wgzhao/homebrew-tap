class HdfsGo < Formula
  desc "Native HDFS client and command-line tool"
  homepage "https://github.com/wgzhao/hdfs"
  license "MIT"

  # Prebuilt static binaries from GitHub Releases, so no Go toolchain or
  # module downloads are needed on the client. The project is pure Go and
  # release.yml builds every target with CGO_ENABLED=0, so these are
  # self-contained and have no runtime dependencies.
  on_macos do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.12.0/gohdfs-v2.12.0-darwin-arm64.tar.gz"
      sha256 "607f794f190c9e9490c5b25f9374ed5abbf00ff778f5dce428579f25c4853822"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.12.0/gohdfs-v2.12.0-darwin-amd64.tar.gz"
      sha256 "7600394574b760cf9743871c7100b4fb1ffc69cc969db3bf759bc0c83e5a916e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.12.0/gohdfs-v2.12.0-linux-arm64.tar.gz"
      sha256 "9ace68eaf4422437c24cc487267a002f915cc66bc1bbf4d42ab16849b5a846c3"
    end
    on_intel do
      url "https://github.com/wgzhao/hdfs/releases/download/v2.12.0/gohdfs-v2.12.0-linux-amd64.tar.gz"
      sha256 "77d3948b038b4c0c22c94604b14499d4003c31c8f387afa7b32f703a500cb3f5"
    end
  end

  def install
    if File.exist?("hdfs-go")
      bin.install "hdfs-go"
    else
      bin.install "hdfs" => "hdfs-go"
    end
    bash_completion.install "bash_completion" => "hdfs-go"
  end

  def caveats
    <<~EOS
      This formula installs the `hdfs-go` command so it can coexist safely with
      the official Hadoop `hdfs` CLI.

      To also invoke it as `hdfs`, define a shell alias (interactive shells only):
        alias hdfs=hdfs-go

      Or install a compatibility symlink (hdfs-go v2.13.0+):
        hdfs-go shim install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hdfs-go --version")
  end
end
