# Deep Future

[简体中文](./README.zh-CN.md) · [Play the upstream version online](https://cloudwu.github.io/deepfuture)

## Quick start

The [Soluna runtimes](./soluna.NOTICE) for Windows x64 and Apple silicon Macs are included. You can skip the engine download and submodule checkout.

**Already have the project?** Double-click the launcher next to `main.game` or run the command from that directory.

| Platform | Double-click | Terminal command |
| --- | --- | --- |
| Windows x64 | `start-windows.bat` | `.\start-windows.bat` |
| Apple silicon Mac (macOS 26 or later) | `start-macos.command` | `./start-macos.command` |

**First time?** Clone the repository, then use the launcher above. You can also [download the ZIP](https://github.com/woshiyaba/dpfuture/archive/refs/heads/main.zip) and extract the entire archive before launching.

```sh
git clone https://github.com/woshiyaba/dpfuture.git
cd dpfuture
```

### Troubleshooting

- **Windows** — If `MSVCP140.dll` or `VCRUNTIME140*.dll` is missing, install the [Microsoft Visual C++ Redistributable (x64)](https://learn.microsoft.com/en-us/cpp/windows/latest-supported-vc-redist?view=msvc-170) and try again.
- **macOS** — If you see `Permission denied`, run `chmod +x start-macos.command soluna-macos-arm64` once in the project root and try again.

### Run the engine directly

Both launchers switch to the game directory automatically. From that directory, you can also run `.\soluna-windows-amd64.exe main.game` on Windows or `./soluna-macos-arm64 main.game` on macOS.

### Linux and other platforms

On Linux x64, download `soluna-linux-amd64` (API 3) from [Soluna releases](https://github.com/cloudwu/soluna/releases/tag/nightly), put it next to `main.game` and run the commands below. For Simplified Chinese, install `WenQuanYi Micro Hei` if needed.

```sh
chmod +x ./soluna-linux-amd64
./soluna-linux-amd64 main.game
```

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
