@echo off
REM Build script for RNAexpression executable (Windows)

echo ===================================
echo RNAexpression Build Script
echo ===================================
echo.

REM Check if Python is installed
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Error: Python is not installed. Please install Python first.
    pause
    exit /b 1
)

REM Install required packages
echo Installing required packages...
pip install -r requirements.txt

REM Build the executable
echo.
echo Building executable with PyInstaller...
pyinstaller --clean --onefile RNAexpression.spec

REM Check if build was successful
if exist "dist\RNAexpression.exe" (
    echo.
    echo ===================================
    echo Build successful!
    echo Executable location: dist\RNAexpression.exe
    echo ===================================
) else (
    echo.
    echo Build failed. Please check the error messages above.
    pause
    exit /b 1
)

pause
