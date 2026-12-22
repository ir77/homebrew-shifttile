# ShiftTile（配布リポジトリ / Homebrew Tap）

ShiftTile は、キーボードショートカットによる手動スナップと、隣接ウィンドウの自動リサイズを組み合わせた macOS 向けウィンドウ管理アプリです。

本リポジトリは、ShiftTile のバイナリ配布（GitHub Releases）および Homebrew Tap 専用の公開リポジトリです。

---

## 主な特徴

- **割り勘スプリット & サイクル**: 1 回のショートカットでアクティブウィンドウと隣接ウィンドウを同時にリサイズ。連打で `1/2 → 1/3 → 1/4 → 3/4 → 2/3` と比率が切り替わります。
- **境界ドラッグの自動追従**: 並べて配置したウィンドウの境界線をドラッグすると、マウスを離したタイミングで隣り合うウィンドウが隙間なく追従します。
- **マルチディスプレイ対応**: ショートカット 1 つでウィンドウを隣のディスプレイへ移動し、そのまま最大化します。
- **メニューバー常駐**: Dock に表示されず軽量に動作します。ショートカットや連動リサイズの ON/OFF、ログイン時自動起動は設定画面から変更できます。

---

## インストール & アップデート

```bash
# 初回インストール
brew tap ir77/shifttile
brew trust ir77/shifttile
brew install --cask shifttile

# アップデート
brew upgrade --cask shifttile
```

※ すでに手動配置などで `/Applications/ShiftTile.app` がある場合は、`brew install --cask shifttile` を `brew install --cask --force shifttile` に置き換えて実行すると Homebrew 管理へ切り替えられます。
