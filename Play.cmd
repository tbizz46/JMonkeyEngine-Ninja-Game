@echo off
setlocal EnableExtensions DisableDelayedExpansion
pushd "%~dp0" || exit /b 1
set "DEPS=dependencies\windows-x64"
set "ARCHIVE=%DEPS%\OpenJDK21U-jre_x64_windows_hotspot_21.0.13.1_2.zip"
set "JRE=.runtime\jdk-21.0.13.1+2-jre"
set "JAVA=%JRE%\bin\java.exe"
set "LIBS=lib/*;%DEPS%/natives/*"
set "CLASSES=build\windows-x64"
set "MODE=%~1"

if not exist "src\mygame\Main.java" goto missing
if not exist "assets\Models\Ninja" goto missing
if not exist "lib\jme3-core-*.jar" goto missing
if not exist "%DEPS%\ecj-*.jar" goto missing
for %%L in (lwjgl lwjgl-assimp lwjgl-glfw lwjgl-jemalloc lwjgl-openal lwjgl-opengl) do (
    if not exist "%DEPS%\natives\%%L-3.3.6-natives-windows.jar" goto missing
)
if not exist "%CLASSES%" mkdir "%CLASSES%" || goto failed
if not exist ".runtime" mkdir ".runtime" || goto failed

rem A partial extraction must be retried, even if java.exe already exists.
if exist "%JRE%\.ready" if exist "%JAVA%" goto compile
if not exist "%ARCHIVE%" goto missing
echo Preparing portable Java for the first launch...
"%SystemRoot%\System32\tar.exe" -xf "%ARCHIVE%" -C ".runtime"
if errorlevel 1 goto unpackError
if not exist "%JAVA%" goto unpackError
echo ready>"%JRE%\.ready"

:compile
echo Compiling Night Ninja Duel...
"%JAVA%" -cp "%DEPS%/*;%LIBS%" org.eclipse.jdt.internal.compiler.batch.Main -21 -proc:none -encoding UTF-8 -d "%CLASSES%" src/mygame
if errorlevel 1 goto failed
if /i "%MODE%"=="--build" goto done
if /i "%MODE%"=="--test" goto tests
echo Opening the arena. Press Enter in the game window to begin.
set "ARGS="
if /i "%MODE%"=="--smoke" set "ARGS=--smoke"
"%JAVA%" --enable-native-access=ALL-UNNAMED "-Djava.io.tmpdir=%CD%\.runtime" -cp "%CLASSES%;assets;%LIBS%" mygame.Main %ARGS%
if errorlevel 1 goto failed
goto done

:tests
"%JAVA%" -cp "%DEPS%/*;%CLASSES%;%LIBS%" org.eclipse.jdt.internal.compiler.batch.Main -21 -proc:none -encoding UTF-8 -d "%CLASSES%" tests/mygame
if errorlevel 1 goto failed
for %%T in (DuelStateTest GameAudioTest NinjaCombatPoseTest FlipTest ModelImportsTest) do (
    "%JAVA%" -ea --enable-native-access=ALL-UNNAMED "-Djava.io.tmpdir=%CD%\.runtime" -cp "%CLASSES%;assets;%LIBS%" mygame.%%T
    if errorlevel 1 goto failed
)
:done
popd
exit /b 0

:missing
echo Game files are missing. In GitHub Desktop, check the branch and pull the latest changes.
echo If you downloaded a ZIP, extract the entire folder before opening Play.cmd.
goto error
:unpackError
echo Could not unpack portable Java. Check free space and folder permissions.
echo Windows 10 version 1803 or newer with tar.exe is required.
goto error
:failed
echo Night Ninja Duel stopped. Check the details above.
echo Use a writable folder on a Windows x64 computer with updated graphics drivers.
:error
popd
if not defined MODE pause
exit /b 1
