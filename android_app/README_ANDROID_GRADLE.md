Building MusicSorter (Kivy) via Gradle

Overview

This project uses Kivy / python-for-android (p4a). Buildozer/p4a generate an Android Gradle project under the build directories and then invoke Gradle to build the final APK. You can either run the full Buildozer workflow (recommended) or run Gradle directly against the generated project.

A. Local build (recommended) — using WSL (Ubuntu) on Windows

1. Install WSL2 and Ubuntu. Open the Ubuntu shell.
2. Install system deps (example for Ubuntu):

```bash
# update and install prerequisites
sudo apt update && sudo apt install -y python3 python3-pip python3-venv openjdk-11-jdk git build-essential zlib1g-dev libssl-dev libffi-dev unzip
# optional helpful tools
sudo apt install -y pkg-config autoconf automake libtool
```

3. Install Buildozer in a virtualenv

```bash
python3 -m venv ~/.buildozer-venv
source ~/.buildozer-venv/bin/activate
pip install --upgrade pip
pip install buildozer
```

4. Copy or clone your project into WSL's filesystem (recommended under your home directory). cd into the `android_app` folder.

5. Run the build (first run downloads the Android SDK/NDK and takes time):

```bash
buildozer android debug
```

Buildozer will internally create a Gradle project and then run Gradle to build the APK. When complete, the APK will be in `bin/` (e.g. `bin/MusicSorter-0.1-debug.apk`) or under `.buildozer/android/platform/build/dists/` depending on Buildozer/p4a version.

6. If you specifically want to run Gradle directly:

- After a successful Buildozer run, find the generated gradle wrapper in the platform build directory. Example locations (may vary):

  - `.buildozer/android/platform/build/dists/<package_name>/build` or
  - `.buildozer/android/platform/build/build/...`

- Search for gradlew:

```bash
# run from the android_app directory
find .buildozer -type f -name gradlew -print | head -n 1
```

- If found, run (from the folder containing gradlew):

```bash
# make it executable and build
chmod +x gradlew
./gradlew assembleDebug
# or
./gradlew assembleRelease
```

B. CI build (GitHub Actions) — builds on ubuntu-latest

I also added a GitHub Actions workflow (in this repo under `.github/workflows/build-apk-gradle.yml`) that performs a headless Buildozer build and uploads the APK artifact. This runs Buildozer which uses Gradle; the workflow is useful if you don't want to install the full Android toolchain locally.

C. Editor (Pylance) warnings about missing Kivy imports

Those "Import 'kivy' could not be resolved" diagnostics are coming from Pylance because Kivy isn't installed in your active interpreter. To remove them you can either:

- Install Kivy in your project's virtualenv used by the editor (not required to build with Buildozer) via pip (in WSL do `pip install kivy`), or
- Add `"python.analysis.extraPaths"` to your VS Code settings that point to the library path where Kivy will be available, or
- Mark the folder as a known third-party library in your workspace settings.

Notes & caveats

- Building an APK requires Linux (WSL2 or a CI runner) because Buildozer/p4a expect a POSIX environment.
- Android 11+ storage model: READ/WRITE_EXTERNAL_STORAGE is scoped; for broad access you may need to use the Storage Access Framework or request MANAGE_EXTERNAL_STORAGE (and meet Play Store policy requirements).
- If you want a truly Gradle-native workflow (writing native Android UI and embedding Python via Chaquopy), that's a different route — Kivy apps are built via p4a/Buildozer and packaged into a Gradle project automatically.

If you'd like, I can:
- Add or enable the GitHub Actions workflow to the repo now (creates `.github/workflows/build-apk-gradle.yml`), or
- Produce exact WSL commands for your Ubuntu setup (including a script), or
- Convert the Kivy UI into a native Android project using Chaquopy (requires rewriting UI in Java/Kotlin).

Tell me which of these you want me to do next.