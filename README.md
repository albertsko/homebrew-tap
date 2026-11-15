# homebrew-tap

Homebrew formulas for projects by [albertsko](https://github.com/albertsko).

| Formula | Project |
| ------- | ------- |
| `sbxr`  | [albertsko/sbxr](https://github.com/albertsko/sbxr): run OCI images as microVMs |

## Install

```sh
brew install albertsko/tap/sbxr
```

Homebrew 6 and later trust only the formula that a fully qualified install names, so no `brew trust` step is needed.

## Update `sbxr` after a release

The formula installs the prebuilt `sbxr_darwin_arm64.tar.gz` release archive and signs it during install, so it has no bottles. After the `sbxr` release `vX.Y.Z` is published, set the version and checksum, then commit and push:

```sh
v=X.Y.Z
sha=$(curl -fsSL "https://github.com/albertsko/sbxr/releases/download/v$v/checksums.txt" | awk '$2 == "sbxr_darwin_arm64.tar.gz" {print $1}')
sed -i '' -e "s|/download/v[^/]*/|/download/v$v/|" -e "s|^  version \".*\"|  version \"$v\"|" -e "s|^  sha256 \".*\"|  sha256 \"$sha\"|" Formula/sbxr.rb
git commit -am "chore: update sbxr to $v" && git push
```
