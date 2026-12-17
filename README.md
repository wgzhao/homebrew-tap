# Homebrew tap

Formulae for [wgzhao](https://github.com/wgzhao)'s command-line tools.

## Formulae

| Formula | Installs | Description |
| --- | --- | --- |
| [lingbox](#lingbox) | `lingbox` | Developer CLI toolbox: encoding, hashing, QR codes, format conversion, terminal image display, and network/IP utilities |
| [hdfs-go](#hdfs-go) | `hdfs` | Native Go HDFS client with Hadoop FileSystem-like commands |
| [hive-go](#hive-go) | `hive-go` | Pure-Go HiveServer2 client and CLI |
| [mongo-go](#mongo-go) | `mongo-go` | Pure-Go MongoDB shell with a built-in SQL-like query engine |

## Install

```sh
brew tap wgzhao/tap
brew trust wgzhao/tap   # required on Homebrew 6+ for non-official taps
brew install lingbox
brew install hdfs-go
brew install hive-go
brew install mongo-go
```

Or install a single formula by fully qualified name, which trusts only that formula:

```sh
brew install wgzhao/tap/hdfs-go
brew install wgzhao/tap/hive-go
brew install wgzhao/tap/mongo-go
```

> `gohdfs` was renamed to `hdfs-go`. Installed copies migrate automatically on
> the next `brew update && brew upgrade`; `brew install gohdfs` still resolves
> to `hdfs-go` via `formula_renames.json`.

## lingbox

[lingbox](https://github.com/wgzhao/lingbox) (玲珑盒) is a cross-platform CLI toolbox for developers: URL/base64/unicode encoding, bcrypt hashing, QR codes, password/UUID generation, JSON/YAML/CSV conversion, terminal image display, and network/IP utilities.

```sh
lingbox --help
```

## hdfs-go

[hdfs-go](https://github.com/wgzhao/hdfs) is a native Go client for HDFS. The formula installs the `hdfs` command-line client, which provides `ls`, `put`, `get`, `cat`, `mkdir`, `rm`, and other Hadoop FileSystem-like commands without requiring a JVM or a local Hadoop installation.

```sh
hdfs --version
hdfs ls /user
```

## hive-go

[hive-go](https://github.com/wgzhao/hive-go) is a pure-Go HiveServer2 client and command-line tool. It speaks the Thrift `TCLIService` protocol directly, so it needs no JVM, Hadoop client libraries, CGO, or local Hive installation. The formula installs the `hive-go` command so it can coexist safely with Homebrew core's Apache Hive (`hive`).

It supports `NONE`, `NOSASL`, and `LDAP` authentication, protocol V10/V6, a REPL and script mode, and table/vertical/Markdown/CSV/TSV/DSV/JSON output.

```sh
hive-go --version
hive-go -u hive2://127.0.0.1:10000/default -n hive -e "SELECT 1"
```

To also invoke it as `hive`, choose one of:

```sh
# 1. Prepend Homebrew's compatibility directory to PATH (tracks brew upgrades automatically)
export PATH="$(brew --prefix hive-go)/libexec/compat:$PATH"

# 2. Interactive shell alias only (leaves scripts untouched)
alias hive=hive-go

# 3. Built-in compatibility symlink (hive-go v0.7.0+)
hive-go shim install
```

## mongo-go

[mongo-go](https://github.com/wgzhao/mongo-go) is a pure-Go, zero-CGO MongoDB
shell and a lightweight alternative to the Node.js-based `mongosh`. It embeds
the `goja` JavaScript engine, so it runs `mongosh`-compatible scripts without
Node.js, and it also supports ad-hoc SQL queries (`SELECT`, `GROUP BY`, `JOIN`,
`EXPLAIN`) over MongoDB collections.

mongo-go v0.5.0 is a pre-1.0 release. Its flags and behavior may change between
minor versions.

```sh
mongo-go --version
mongo-go "mongodb://127.0.0.1:27017/test"
mongo-go --eval "db.users.find({age: {$gt: 18}})"
```

## Platforms

All formulae install prebuilt static binaries from GitHub Releases:

| Formula | macOS Intel | macOS Apple Silicon | Linux x86_64 | Linux arm64 |
| --- | :-: | :-: | :-: | :-: |
| lingbox | yes | yes | yes | yes |
| hdfs-go | yes | yes | yes | yes |
| hive-go | yes | yes | yes | yes |
| mongo-go | yes | yes | yes | yes |

## Automation

A scheduled GitHub Actions workflow (`.github/workflows/autobump.yml`) checks the
upstream repositories once a day and, when a new release appears, downloads the
four platform assets, recalculates their SHA-256 checksums, and opens a pull
request updating the affected formulae. The workflow can also be run manually
from the Actions tab.

## Note

The lingbox formula is also prepared for submission to [homebrew/homebrew-core](https://github.com/Homebrew/homebrew-core), which requires the repository to gain some traction first (see Homebrew's [notability policy](https://docs.brew.sh/Adding-Software-to-Homebrew#well-knownness)).
