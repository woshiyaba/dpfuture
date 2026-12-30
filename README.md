# Deep Future

[简体中文](./README.zh-CN.md) · [Play the upstream version online](https://cloudwu.github.io/deepfuture)

## Quick start

### Apple silicon Macs running macOS 26 or later

The [Soluna runtime `soluna-m`](./soluna-m.NOTICE) is included. You can skip the engine download, submodule checkout and build.

**First launch** — clone the repository and start the game in Terminal.

```sh
git clone https://github.com/woshiyaba/dpfuture.git
cd dpfuture
./soluna-m main.game
```

**Already have the project?** Run this command from the directory containing `main.game`.

```sh
./soluna-m main.game
```

If you see `Permission denied`, run `chmod +x ./soluna-m` once and try again.

### Windows and Linux

Clone this repository or download and extract the source archive. Download the matching [Soluna runtime](https://github.com/cloudwu/soluna/releases/tag/nightly) (API 3), place it next to `main.game` and run the command from that directory.

| Platform | Runtime filename | Launch command |
| --- | --- | --- |
| Windows x64 (PowerShell) | `soluna-windows-amd64.exe` | `.\soluna-windows-amd64.exe main.game` |
| Linux x64 | `soluna-linux-amd64` | `./soluna-linux-amd64 main.game` |

On Linux, run `chmod +x ./soluna-linux-amd64` before the first launch. For Simplified Chinese, install `WenQuanYi Micro Hei` if needed.

On other platforms, including Intel Macs, install a compatible [Soluna](https://github.com/cloudwu/soluna) runtime (API 3). If `soluna` is on your `PATH`, run `soluna main.game` from the project root.

## About the game

> Settle worlds, advance techs, and endlessly evolve your galaxy's deep future.

This is a digital version of the board game [Deep Future](https://boardgamegeek.com/boardgame/194986/deep-future) originally designed by [R. Winder](https://boardgamegeek.com/boardgamedesigner/89526/r-winder). Both English and Simplified Chinese are supported. It can be played on Windows, Linux, and macOS.

Deep Future is a “**Make-as-You-Play**” game, which means that the game starts with a few materials (a map, paper, index cards, and colored cubes) and the remaining components will be generated as needed during play. Each game will see the addition of new cards, which represent the worlds in the galaxy, the techs invented, and the lasting impact of previous civilizations.

The [rules](./rules/Deep_Future_Rules_1_6.pdf) include tables and guidelines for creating new cards as needed, and this makes every copy of Deep Future an evolving galaxy. In addition, it means that each game inherits all components added or changed in the previous games. The galaxy’s content — its worlds, techs, and history — can grow endlessly over a connected campaign as players return to see what each new era holds for the future of humanity.

## Screenshots

<img width="2046" height="1534" alt="deepfuture" src="https://github.com/user-attachments/assets/2c9b8f80-20be-4377-902e-406615aa1691" />

## Testing & Feedback

Feedback is welcome. Please include your save file when reporting issues. The save file can be found at:

- Windows: `%USERPROFILE%\Documents\My Games\deepfuture\save.txt`
- macOS & Linux: `~/.local/share/deepfuture/save.txt`
- Web: Browser Local Storage

To share your thoughts about the game, please use Discussions.
