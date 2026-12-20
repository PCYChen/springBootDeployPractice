@echo off
rem build-package.bat - build the 3 components on Windows and create deployment.zip
setlocal
cd /d %~dp0

call mvnw.cmd clean package -DskipTests > build.log 2>&1
set BUILD_EXIT=%errorlevel%
type build.log
if not "%BUILD_EXIT%"=="0" (
    echo Maven build failed
    pause
    exit /b 1
)

if exist build rmdir /s /q build
if exist deployment.zip del deployment.zip

for %%c in (component1 component2 component3) do (
    mkdir build\%%c
    copy /y %%c\target\app.jar build\%%c\ >nul
    copy /y scripts\start.sh build\%%c\ >nul
    copy /y scripts\stop.sh build\%%c\ >nul
)

tar -a -c -f deployment.zip -C build component1 component2 component3
if errorlevel 1 (
    echo Failed to create deployment.zip
    pause
    exit /b 1
)

echo created deployment.zip
pause
