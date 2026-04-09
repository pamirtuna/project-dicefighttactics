@echo off
setlocal

set "GODOT_EXE=E:\SteamLibrary\steamapps\common\Godot Engine\godot.windows.opt.tools.64.exe"

if "%~1"=="--version" (
  echo 4.4.1
  exit /b 0
)

if not exist "%GODOT_EXE%" (
  echo Godot executable not found: %GODOT_EXE% 1>&2
  exit /b 1
)

"%GODOT_EXE%" %*
