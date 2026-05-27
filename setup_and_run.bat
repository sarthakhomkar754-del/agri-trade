@echo off
title AGRI TRADE - Setup and Run
color 0F

echo =============================================================
echo        WELCOME TO AGRI TRADE - Setup and Run Script
echo =============================================================
echo.

:: STEP 1: Java Check
echo [STEP 1/4] Checking Java...
java -version >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Java not found. Please install JDK 11 or higher.
    pause
    exit /b 1
)
echo [OK] Java is ready.
echo.

:: STEP 2: Maven Check
echo [STEP 2/4] Checking Build Tools...

:: Check if local Maven exists
if exist "%~dp0tools\apache-maven-3.9.12\bin\mvn.cmd" (
    echo [OK] Using included Maven.
    set "PATH=%~dp0tools\apache-maven-3.9.12\bin;%PATH%"
    goto maven_ok
)

:: Check if system Maven exists
mvn -version >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo [OK] Using system Maven.
    goto maven_ok
)

:: Download Maven if not found
echo [INFO] Downloading Maven...
if not exist "%~dp0tools" mkdir "%~dp0tools"
powershell -Command "& { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $ProgressPreference = 'SilentlyContinue'; Invoke-WebRequest -Uri 'https://dlcdn.apache.org/maven/maven-3/3.9.12/binaries/apache-maven-3.9.12-bin.zip' -OutFile '%~dp0tools\maven.zip'; Expand-Archive -Path '%~dp0tools\maven.zip' -DestinationPath '%~dp0tools' -Force; Remove-Item '%~dp0tools\maven.zip' }"

if exist "%~dp0tools\apache-maven-3.9.12\bin\mvn.cmd" (
    echo [OK] Maven installed.
    set "PATH=%~dp0tools\apache-maven-3.9.12\bin;%PATH%"
) else (
    echo [ERROR] Maven installation failed.
    pause
    exit /b 1
)

:maven_ok
echo.

:: STEP 3: Build
echo [STEP 3/4] Building Application...
call mvn clean compile -f "%~dp0pom.xml"
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Build failed.
    pause
    exit /b 1
)
echo [OK] Build complete.
echo.

:: STEP 4: Run
echo [STEP 4/4] Starting Server...
echo =============================================================
echo.
echo    App starting at: http://localhost:8080/
echo    Close this window to stop.
echo.
echo =============================================================
call mvn tomcat7:run -f "%~dp0pom.xml"
pause
