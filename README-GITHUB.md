MusicSorter
============

A small Python tool and GUI to organize and sort music files into folders based on metadata (artist, album, track, etc.).

This repository contains:

- `sort_music.py` — core CLI sorter logic (reads metadata, builds destination paths, copies/moves files).
- `gui_sorter.py` — PySide6-based desktop GUI around the sorter (preview, edit tags, progress, reports).
- `android_app/` — Kivy scaffold and Buildozer spec for building an Android APK. Includes a helper `wsl_build.sh` and a GitHub Actions workflow to build the APK on CI.
- `build_exe.ps1` — PowerShell helper to produce a Windows onedir/onefile build via PyInstaller.
- `tokens.json` — design tokens used by the GUI.

Quick links
-----------
- Android Build (CI): `.github/workflows/build-apk-gradle.yml` — Buildozer on ubuntu-latest and upload APK artifact.
- Local Android (WSL): `android_app/wsl_build.sh` — helper script to create a build venv, install buildozer/p4a, and run Buildozer.

Getting started (recommended paths)
-----------------------------------
Option A — Build Android APK locally (WSL, recommended)

1. Install WSL (Ubuntu) on Windows if not already installed. See Microsoft docs or run in PowerShell as Admin:
   wsl --install -d Ubuntu

2. Copy the repository into WSL for best I/O (recommended):
   mkdir -p ~/music-sorter
   cp -r /mnt/d/'music sorter'/* ~/music-sorter/
   cd ~/music-sorter/android_app

3. Make helper script executable and run it:
   chmod +x wsl_build.sh
   ./wsl_build.sh

Note: the first Buildozer run downloads Android SDK/NDK and may take 30–90+ minutes and several GB of disk.

Option B — Use CI to build (GitHub Actions)

1. Push this repo to GitHub (create a new repo). The workflow at `.github/workflows/build-apk-gradle.yml` runs Buildozer on `ubuntu-latest` and uploads the APK as an artifact.
2. After the workflow completes, download the artifact from the workflow run.

Windows desktop build
---------------------
- Use `build_exe.ps1` on Windows (PowerShell) to run PyInstaller inside the project venv and produce a `dist/MusicSorter/` onedir build.

Editor notes
------------
- If your editor (Pylance) shows "Missing import: kivy", that means Kivy isn't installed in the interpreter used by your editor; you can ignore that for packaging via Buildozer. To silence editor warnings, install Kivy in your workspace venv or use the stubs in `android_app/main.py`.

License & Contributing
----------------------
Add your license here (MIT/Apache/BSD). If you'd like, I can add a `LICENSE` file and a `CONTRIBUTING.md` template.

Need help?
-----------
If you'd like, I can:
- Add this README to the repo and make a local commit.
- Initialize a GitHub repo and push it (you'll need to provide a remote URL and credentials or run the push yourself — I can show the exact commands).
- Create a `wsl_build.sh` wrapper (already present) and a CI workflow (already added).

Tell me whether you want me to commit this README locally and/or attempt to push to a GitHub remote (if so give me the remote URL or run the push yourself after I commit).