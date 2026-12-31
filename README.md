# homebrew-tap
Homebrew tap for Dropvert, a drag-and-drop image converter for macOS

[Dropvert](https://github.com/Suemura/dropvert)（macOS 用のドラッグ&ドロップ画像コンバータ）を Homebrew で入れるための tap です。

```sh
brew install --cask suemura/tap/dropvert
```

- Apple シリコンの Mac と macOS 15 以降が必要です / Requires Apple silicon and macOS 15 or later
- インストール時に手元でビルドするため、Command Line Tools（`xcode-select --install`）が必要です / Built on your Mac at install time, so the Command Line Tools are required

更新は `brew upgrade --cask dropvert`、削除は `brew uninstall --cask dropvert` です。
