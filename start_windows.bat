@echo off
REM Builds the simulation image (first time takes 10-20 min) and starts it.
REM Then open http://localhost:6080 in your browser.

cd /d "%~dp0"

echo Building the simulation image...
docker build -t multi-robot-formation .
if errorlevel 1 (
    echo.
    echo Build failed. Is Docker Desktop running?
    pause
    exit /b 1
)

echo.
echo Starting... open http://localhost:6080 in your browser.
echo Close this window or press Ctrl+C to stop.
start "" http://localhost:6080
docker run --rm -it -p 6080:80 --shm-size=1g --name formation multi-robot-formation
