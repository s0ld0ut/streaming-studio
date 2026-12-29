@echo off
cd /d "%~dp0"
if not exist "bin\64bit\StreamingStudio.exe" (
  echo Bitte zuerst die ZIP-Datei komplett entpacken.
  pause
  exit /b 1
)
set "SSDIR=%~dp0bin\64bit"
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([IO.Path]::Combine([Environment]::GetFolderPath('Desktop'),'Streaming Studio.lnk')); $s.TargetPath=[IO.Path]::Combine($env:SSDIR,'StreamingStudio.exe'); $s.WorkingDirectory=$env:SSDIR; $s.Save()"
if errorlevel 1 (echo Das Symbol konnte nicht erstellt werden.) else (echo Fertig. "Streaming Studio" liegt jetzt auf dem Desktop.)
pause
