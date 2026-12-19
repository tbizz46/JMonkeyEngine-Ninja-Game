# Windows x64 dependencies

[Play.cmd](../../Play.cmd) uses the same Java sources, assets and engine JARs as
the Mac build. These Windows-only dependencies stay outside `lib/` so the Mac
packaging script will not copy them. Everything needed to play can be fetched
through GitHub Desktop in one checkout, including for offline use.

- Eclipse Temurin 21.0.13.1+2 for Windows x64 is the original portable JRE
  archive. The launcher unpacks it into the ignored `.runtime/` directory.
  No installer runs and no system Java settings change. License notices are
  in the runtime's `legal/` directory. See the [Temurin release](https://github.com/adoptium/temurin21-binaries/releases/tag/jdk-21.0.13.1%2B2)
  for the matching source archive.
- [Eclipse Compiler for Java 3.39.0](https://github.com/eclipse-jdt/eclipse.jdt.core/tree/R4_33)
  runs on the JRE to compile into `build/windows-x64/`. It is a build dependency
  only. See [EPL 2.0](EPL-2.0.txt) and the JAR's `about.html`.
- The six LWJGL 3.3.6 native JARs provide the Windows DLLs for LWJGL core,
  Assimp, GLFW, jemalloc, OpenAL and OpenGL. They match the version in `lib/`.
  See the [LWJGL license](../monkeywrench/licenses/lwjgl3-LICENSE.txt),
  [third-party notices](https://www.lwjgl.org/license) and
  [Assimp license](../monkeywrench/licenses/Assimp-LICENSE.txt).

[manifest.json](manifest.json) records the upstream downloads and SHA-256
checksums. When upgrading Java, update the ZIP name and versioned directory in
`Play.cmd` together. The launcher writes its ready marker after extraction so
that an interrupted setup will retry on the next run.

## Verification for issue 12

The Windows launcher ran under Wine with a virtual display, software OpenGL,
bsdtar and a virtual audio device. The five test suites passed and the arena
check loaded both fighters, checked their uniform colors, exercised both sword
grips, kicks and flips, and verified sound events, pause, victory and rematch.
The model import test intentionally reports a malformed OBJ before its PASS
line. The Mac SDK, physical Windows hardware, speaker output and the VS Code
and GitHub Desktop interfaces were not tested in this environment.
