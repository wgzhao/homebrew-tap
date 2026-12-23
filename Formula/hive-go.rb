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
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.0/hive-go-v0.8.0-darwin-arm64.tar.gz"
      sha256 "67b81a70e7e89e207cfc3f7b3055be809a9641b2e8a37cb9d581b14050169cc9"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.0/hive-go-v0.8.0-darwin-amd64.tar.gz"
      sha256 "0fc8db941aed84320fb90b8eec3d92b1ee087bca702af93c728adffed1b85e39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.0/hive-go-v0.8.0-linux-arm64.tar.gz"
      sha256 "72834105ac9ec9ebf7ea1b26cef2f9a83ef0392eb1ced45ddc1938302d79a2e8"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.0/hive-go-v0.8.0-linux-amd64.tar.gz"
      sha256 "a9e5a51b10d758feab9e53408c5221c59c84239b2b9e7211afcd19d201b89c67"
    end
  end

  def install
    if File.exist?("hive-go")
      bin.install "hive-go"
    else
      bin.install "hive" => "hive-go"
    end
    (libexec/"compat").install_symlink bin/"hive-go" => "hive"
  end

  def caveats
    <<~EOS
      This formula installs the `hive-go` command so it can coexist safely with
      Homebrew core's Apache Hive (`hive`).

      To also invoke it as `hive`, choose one of:
        1. Add the compatibility directory to your PATH (updates automatically on brew upgrade):
             export PATH="#{opt_libexec}/compat:$PATH"
        2. Define a shell alias (interactive shells only, leaves scripts untouched):
             alias hive=hive-go
        3. Create a symlink with the built-in shim command (hive-go v0.7.0+):
             hive-go shim install

      hive-go #{version} is a pre-1.0 public preview. Its flags and Go API may
      change without notice.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hive-go --version")
    assert_match version.to_s, shell_output("#{libexec}/compat/hive --version")
  end
end
