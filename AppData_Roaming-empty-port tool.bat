@echo off

rem must run in admin mode; symlink needs elevated access

TITLE Portable Linker FOR appdata/roaming games

COLOR 0A

echo portable game linker by j

set Options=Create New Link [CL], Delete Existing Link [DL] {NotCaseSensitive}

echo %Options%

:RequestOption

set /p Options=Enter Option CL/DL:

if /I %Options%==CL (goto CreateLink)

if /I %Options%==DL (goto DeleteLink) else (goto RequestOption)

:CreateLink
rem create a roaming folder inside of game folder and inside the Local folder create the data folder
set SourceFolder=%~dp0%Roaming\(your game data folder here for example UNDERTALE for undertale)

cd %Appdata%

mklink /D (game data folder name here) "%SourceFolder%"

echo Link Created To GAME succesfully

pause

EXIT /B 0

:DeleteLink

REM echo Hi

IF EXIST %Appdata%\(game data folder name here) rmdir %Appdata%\(game data folder name here)

echo Link To StarDewValley Deleted succesfully

pause

EXIT /B 0