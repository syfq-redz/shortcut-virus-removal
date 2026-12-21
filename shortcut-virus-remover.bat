@echo off
setlocal enabledelayedexpansion
title Shortcut Virus Remover

echo ============================================
echo   Shortcut Virus Remover
echo ============================================
echo.
echo This will:
echo   1. Unhide all files on the target drive
echo   2. Delete autorun.inf if present
echo   3. Delete all .lnk shortcuts on the target drive
echo.
echo WARNING: ALL .lnk files on the target drive will be deleted,
echo including any legitimate shortcuts you created.
echo.

set /p "drive=Enter drive letter (e.g. E): "
if "%drive%"=="" (
  echo No drive entered. Exiting.
  pause
  exit /b 1
)

:: Strip a trailing colon or backslash if the user typed one
set "drive=%drive::=%"
set "drive=%drive:\=%"

if not exist "%drive%:\" (
  echo Drive %drive%: not found. Exiting.
  pause
  exit /b 1
)

echo.
echo [1/3] Unhiding files on %drive%: ...
attrib -s -h -a /s /d "%drive%:\*.*"

echo [2/3] Removing autorun.inf if present...
if exist "%drive%:\autorun.inf" del /a /f /q "%drive%:\autorun.inf"

echo [3/3] Deleting .lnk shortcuts on %drive%: ...
del /a /f /q /s "%drive%:\*.lnk"

echo.
echo Done. Check the drive now.
pause
