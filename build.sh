#!/bin/bash
# Build script for RNAexpression executable (Linux/Mac)

echo "==================================="
echo "RNAexpression Build Script"
echo "==================================="
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "Error: Python 3 is not installed. Please install Python 3 first."
    exit 1
fi

# Install required packages
echo "Installing required packages..."
pip3 install -r requirements.txt

# Build the executable
echo ""
echo "Building executable with PyInstaller..."
pyinstaller --clean --onefile RNAexpression.spec

# Check if build was successful
if [ -f "dist/RNAexpression" ]; then
    echo ""
    echo "==================================="
    echo "Build successful!"
    echo "Executable location: dist/RNAexpression"
    echo "==================================="
else
    echo ""
    echo "Build failed. Please check the error messages above."
    exit 1
fi
