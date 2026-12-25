@echo off
set PKG=%~1
if "%PKG%"=="" (
  set /p PKG="Enter package name to restore (e.g. com.transsion.phonemaster): "
)
adb shell cmd package install-existing %PKG%
pause