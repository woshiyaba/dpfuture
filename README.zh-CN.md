# 深远未来

[English](./README.md) · [原版在线体验](https://cloudwu.github.io/deepfuture)

## 快速启动

### Apple 芯片 Mac（macOS 26 及以上）

仓库已内置 [Soluna 运行时 `soluna-m`](./soluna-m.NOTICE)，无需下载或编译引擎，也无需拉取子模块。

**首次启动**时，在终端中克隆仓库并运行游戏。

```sh
git clone https://github.com/woshiyaba/dpfuture.git
cd dpfuture
./soluna-m main.game
```

**已下载项目**的用户只需在 `main.game` 所在目录运行一条命令。

```sh
./soluna-m main.game
```

如果提示 `Permission denied`，先执行一次 `chmod +x ./soluna-m`，再重新启动。

### Windows 和 Linux

克隆本仓库或下载并解压代码。从 [Soluna 发布页](https://github.com/cloudwu/soluna/releases/tag/nightly) 下载对应的运行时（API 3），放在 `main.game` 所在目录，然后在该目录启动游戏。

| 平台 | 运行时文件名 | 启动命令 |
| --- | --- | --- |
| Windows x64（PowerShell） | `soluna-windows-amd64.exe` | `.\soluna-windows-amd64.exe main.game` |
| Linux x64 | `soluna-linux-amd64` | `./soluna-linux-amd64 main.game` |

Linux 首次运行前执行 `chmod +x ./soluna-linux-amd64`。如缺少中文字体，可安装 `WenQuanYi Micro Hei`。

其他平台（包括 Intel Mac）需自行安装兼容的 [Soluna](https://github.com/cloudwu/soluna)（API 3）。如果 `soluna` 已加入 `PATH`，在项目根目录运行 `soluna main.game` 即可。

## 游戏介绍

> 拓殖星球，发展科技，永无止境地进化你银河系的深远未来。

这是桌面游戏 [Deep Future](https://boardgamegeek.com/boardgame/194986/deep-future) 的数字版本，最初由 [R. Winder](https://boardgamegeek.com/boardgamedesigner/89526/r-winder) 设计。支持英文和简体中文。可在 Windows、Linux 和 macOS 上游玩。

深远未来是一款“**边玩边创造**”的游戏，这意味着一开始游戏只有一些基础材料（地图、纸张、索引卡片和彩色方块），其余组件会在游戏过程中根据需要生成。每一场游戏都会加入新的卡牌，这些卡牌代表银河系中的世界、所发明的科技，以及前世文明留下的持久影响。

[规则](./rules/Deep_Future_Rules_1_6_CN.md) 包含了按需创建新卡牌的表格和指南，这使得每一份《深远未来》都成为一个不断演化的银河系。此外，每一局游戏都会继承前几局游戏所添加或更改的内容。银河系的内容——它的星球、科技和历史——可以随着玩家不断回归，串联成一段又一段串联的战役，在连绵不断的演化中看到人类未来的新篇章。

## 游戏截图

<img width="2044" height="1532" alt="deepfuture-zhcn" src="https://github.com/user-attachments/assets/5c00b920-02bf-4bec-a850-4d22ba0f0c77" />

## 测试与反馈

游戏正在持续开发与改进中，欢迎参与测试并提供反馈。遇到问题请带上存档文件提交 issue，存档文件可在以下位置找到:

- Windows: `%USERPROFILE%\Documents\My Games\deepfuture\save.txt`
- macOS & Linux: `~/.local/share/deepfuture/save.txt`
- Web: 浏览器 Local Storage

关于游戏内容的交流，请在 Discussions 中发帖。
