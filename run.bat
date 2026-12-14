@echo off
setlocal
cd /d "%~dp0"
echo ============================================
echo          DSA ESCAPE ROOM - HITMS
echo ============================================
where javac >nul 2>nul
if errorlevel 1 (
  echo ERROR: JDK 17 or newer is required.
  echo Install a JDK and make sure javac is in PATH.
  pause
  exit /b 1
)
if exist build rmdir /s /q build
mkdir build
echo Compiling DSA + GUI + Audio + Main Application...
javac -encoding UTF-8 -d build src\dsa\*.java src\gui\*.java src\audio\*.java src\app\*.java
if errorlevel 1 (
  echo.
  echo Compilation failed. Please share the errors for fixing.
  pause
  exit /b 1
)
echo.
echo Starting DSA Escape Room...
java -cp build DSAEscapeRoom
pause
endlocal
