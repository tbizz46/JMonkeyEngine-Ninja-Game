# Night Ninja Duel

Source: https://github.com/tbizz46/JMonkeyEngine-Ninja-Game

Issues and work board: https://github.com/users/tbizz46/projects/6/views/1

A 3D arena fight in a moonlit field. Move around a computer ninja and use swords, kicks, blocks, and jumps.
This is a first playable game, built with jMonkeyEngine 3.9.0.

## Play

### Windows 10 or 11 on an Intel or AMD 64-bit PC

1. In GitHub Desktop, select **JMonkeyEngine-Ninja-Game** and click **Fetch origin**.
   While the Windows update is under review, choose **Current Branch → feature/windows-x64**.
   Click **Pull origin** if offered.
2. Choose **Repository → Show in Explorer** and double-click **Play.cmd**.
   The first launch unpacks the included Java runtime locally. The launcher
   compiles the game each time you start it.
3. When the arena opens, press **Enter** to play.

In VS Code, open the repository folder and press **Ctrl+Shift+B** to run the
**Play Night Ninja Duel** task. You can also run `.\Play.cmd` in the terminal.
No Java installation, SDK, debugger extension or separate game download is needed.

If you only see `run.command`, check the branch and fetch again. That file is
the Mac launcher. If Java setup was interrupted, close the game and retry
`Play.cmd`. To reset the local copy, remove only the `jdk-…-jre` folder inside
`.runtime` and relaunch. Windows needs the built-in `tar.exe` (Windows 10
version 1803 or newer), a writable checkout and an OpenGL graphics driver.

### macOS

For the local Mac app, open `dist/Night Ninja Duel.app` and press **Enter**.
That build is kept on the development Mac and is not stored in Git.
For a fresh clone, install the jMonkeyEngine SDK beside this folder and
double-click `run.command` to compile and play.

### Controls

The blue ring marks your ninja. The red ring marks the computer.
Both use the ninja model shipped with the SDK.

| Key | Action |
| --- | --- |
| W / A / S / D or arrow keys | Move across the 3D arena |
| J | Two-handed sword strike |
| L | Kick |
| K (hold) | Block |
| Space | Jump |
| F + direction | Flip in that WASD/arrow direction |
| F alone | Flip in the current facing direction |
| Escape or P | Pause / resume |
| Enter | Start, resume, or rematch |
| Q | Quit from start, pause, or results |
| M | Toggle music |
| N | Toggle sound effects |

Get close before you swing. A sword hit does 14 damage; a blocked sword does 3.
A kick has a shorter reach and does 10 damage; a blocked kick does 2.
Both ninjas turn toward each other. You can move around a strike to dodge it.
The first ninja to reach zero health loses. Enter starts a fresh round.
Leaving the window pauses the match.

## Edit in jMonkeyEngine SDK on macOS

Choose **File > Open Project**, then select this `NightNinjaDuel` folder.
The project uses the SDK's Ant project support. Run Project starts the game.
You can also open `src/mygame/Main.java` to change the scene and controls.
`DuelState.java` holds the combat rules.

Double-click `run.command` to build and run from source. Keep this source
folder beside `jMonkeyEngine SD.app`; the script uses its Java runtime.
The packaged app includes Java and does not need that folder layout.

To check the combat rules in Terminal:

```sh
./run.command --test
```

## Assets and scope

The ninja model, its texture, its sword and all character animations come
from the installed SDK's `jme3-testdata.jar`, under `Models/Ninja/`.
The field texture comes from `Textures/Terrain/splat/grass.jpg` in that jar.
Trees, hills, moon, stars, lanterns, and fighter markers use engine shapes.
No outside character downloads or paid assets were used.

Asset source: https://github.com/jMonkeyEngine/jmonkeyengine/tree/master/jme3-testdata
SDK source: https://github.com/jMonkeyEngine/sdk/releases/tag/v3.9.0-stable-sdk2
Retain upstream asset notices and review each asset's terms before publishing.
This project includes engine libraries copied from the installed SDK.

This first version has one arena, one computer opponent, sound effects, and original background music.
The angled camera tracks the center of the fight.
It supports keyboard play on macOS Apple Silicon and Windows x64. There is no gamepad or
multiplayer mode.

## Checks performed

Windows checks are available in the repository terminal. Run
`.\Play.cmd --build` to compile, `.\Play.cmd --test` for the five test
suites and `.\Play.cmd --smoke` for the automated arena sequence.
See [Windows dependencies and verification](dependencies/windows-x64/README.md).

Combat checks passed for starting, missed swings, hit range, one hit per
swing, reduced block damage, pause, defeat, rematch, and jump landing.
A live graphics test on the Apple M3 loaded both animated ninjas and
passed combat, pause, victory, and rematch.
The packaged Mac app opened. Its start screen, health bars, and defeat
screen were inspected. A scene review led to fixes for pine orientation,
moon placement, and field brightness.

The interface was checked for visible results, clear task labels,
pause/resume and rematch, consistent keys, safe input states, control help,
repeat play, a clear fight view, build failure messages, and help at start.
Full manual combat balance, SDK Run Project, gamepad input and a physical
Windows PC remain unverified. This version has no save or upload flow.

## Reporting issues

Report bugs and requests in this repository's Issues tab. Include what you
did, what you expected, and what happened. Work is tracked on project 6.
When you report issues in our coding sessions, the agent should create or
update the issue and add it to that board, as described in AGENTS.md.
This is a session workflow; no GitHub auto-add rule has been configured.

## Importing more 3D models

MonkeyWrench 1.0.1 is installed and enabled for new model imports.
See [the import guide](dependencies/monkeywrench/README.md) for model paths,
supported formats, dependencies, and checks. The current ninjas keep
their existing animation loader.

Run `./package-mac.command` to build the Mac app with the latest source
and all required libraries. The script keeps a prior app as a backup.

## 3D arena and kicking change list

See [all code changes and checks](docs/3D_ARENA_KICKS_CHANGES.md) for the
file-by-file list for [issue #4](https://github.com/tbizz46/JMonkeyEngine-Ninja-Game/issues/4).

## Ninja uniform colors

Your ninja wears blue; the CPU wears red. These match the existing health
bars and floor markers. See [issue 6 changes and render evidence](docs/ISSUE_6_UNIFORMS.md).

## Sound and music

The game includes a quiet drum-and-ambience loop and sounds for sword
swings, kicks, hits, blocks, jumps, landings, round start, and win/lose.
Press **M** to toggle music or **N** to toggle effects. Current settings
are shown under the controls. Pause and focus loss pause music and stop
active effects. Rematch keeps your choices for this session.

See [issue 8 code changes and checks](docs/ISSUE_8_AUDIO_CHANGES.md).

## Two-handed swords and directional flips

Both ninjas now use a two-handed sword strike. Hold a WASD/arrow direction
and press F to flip that way. F without a direction follows current facing.
The flip uses the bundled backflip animation, travels a fixed distance,
and has a short cooldown. You can pause it and resume it.

See [issue 10 code changes, checks, and images](docs/ISSUE_10_FIGHT_FEATURES.md).
