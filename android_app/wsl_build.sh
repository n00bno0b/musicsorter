#!/bin/sh
# Helper to build the Kivy Android APK inside WSL (Ubuntu).
# Usage:
#   cd /path/to/android_app
#   chmod +x wsl_build.sh
#   ./wsl_build.sh

set -eu
SCRIPTDIR="$(cd "$(dirname "$0")" && pwd)"
cd "$SCRIPTDIR"

echo "Working directory: $SCRIPTDIR"

# Ensure sort_music.py is present in this folder (Buildozer bundles local files)
if [ ! -f ./sort_music.py ]; then
  if [ -f ../sort_music.py ]; then
    echo "Copying ../sort_music.py -> ./"
    cp ../sort_music.py .
  else
    echo "Warning: ../sort_music.py not found. Ensure your sorter core is available in the project root or copy it into android_app/." >&2
  fi
else
  echo "sort_music.py already present in android_app/"
fi

# Create and activate a build venv if missing
if [ ! -d "$HOME/.buildozer-venv" ]; then
  echo "Creating python venv at $HOME/.buildozer-venv"
  python3 -m venv "$HOME/.buildozer-venv"
fi

# shellcheck source=/dev/null
. "$HOME/.buildozer-venv/bin/activate"

echo "Upgrading pip, setuptools and wheel"
python -m pip install --upgrade pip setuptools wheel

echo "Installing/Upgrading Buildozer and python-for-android"
python -m pip install --upgrade buildozer python-for-android

# Print some environment info
echo "Python: $(python --version)"
echo "pip: $(python -m pip --version)"

# Run buildozer
echo "Starting Buildozer (this will download Android SDK/NDK on first run and may take a long time)"
# Use verbose to get helpful logs
buildozer -v android debug

echo "Build finished. Check bin/ for APKs and .buildozer/ for intermediate build artifacts."
