# GitHao 的 Homebrew Tap

[GitHao](https://github.com/chihhaocooly/githao) 是在終端機查看 Git 分支圖、提交與檔案差異的工具。支援 Apple Silicon 和 Intel Mac。需要 Homebrew 和 Git，安裝時不需編譯 Rust。

## 安裝與試用

```bash
brew install chihhaocooly/tap/githao
githao --demo --color
```

按 `q` 離開示範，再到自己的 Git 專案執行 `githao`。

## 更新

```bash
brew update
brew upgrade chihhaocooly/tap/githao
```

## 解除安裝

```bash
brew uninstall chihhaocooly/tap/githao
```

## 版本來源

GitHao 發佈新版時，GitHub Actions 會將 [Release](https://github.com/chihhaocooly/githao/releases) 的下載網址與各架構的 SHA-256 校驗碼寫入 `Formula/githao.rb`。請在 [GitHao 主專案](https://github.com/chihhaocooly/githao/issues) 回報問題。
