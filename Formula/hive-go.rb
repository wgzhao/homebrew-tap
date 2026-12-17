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
      url "https://github.com/wgzhao/hive-go/releases/download/v0.7.0/hive-go-v0.7.0-darwin-arm64.tar.gz"
      sha256 "d1dbc3e542e1e9165353257464da89cbd3d1ffbaa855fc07bc9e06f7ca7e6cda"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.7.0/hive-go-v0.7.0-darwin-amd64.tar.gz"
      sha256 "3b73c2380fddd88eebf9736093618889c8638d6a3980d499fcedfe9127c1363c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.7.0/hive-go-v0.7.0-linux-arm64.tar.gz"
      sha256 "d207743e4fb2400015905aa6cdb4253fc2668f5e7ff6283f43152ce0aea8ed5a"
    end
    on_intel do
      url "https://github.com/wgzhao/hive-go/releases/download/v0.7.0/hive-go-v0.7.0-linux-amd64.tar.gz"
      sha256 "b6fe67814a16b4308d9f49726a8fe3e5daad8164726fb9c5d9b6e681d4bca9a0"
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
