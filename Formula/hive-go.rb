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
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.1/hive-go-v0.8.1-darwin-arm64.tar.gz"
      sha256 "8c86f1627e15679121f9c18b1aa04af0360a0e8115eaacfb5c0e98f9625733d6"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.1/hive-go-v0.8.1-darwin-amd64.tar.gz"
      sha256 "9e80f0c1cd0ff5b77d8ff59aa084ae596bd4ea8b58b08308770d6be92ffa9d3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.1/hive-go-v0.8.1-linux-arm64.tar.gz"
      sha256 "a5513cd35fc3d8744368a6df1062d7ee763332bfc0e2ece347b25a3ef1579a82"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.8.1/hive-go-v0.8.1-linux-amd64.tar.gz"
      sha256 "a9191b54842c1bbcfe79b2a71d7b1319db16de04b62abfa1a2e27c2f9c0f1fe2"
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
