#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FLUTTER_DIR="${ROOT_DIR}/flutter"

if ! command -v flutter >/dev/null 2>&1; then
  echo 'Flutter SDK not found. Install the stable SDK before generating platform folders.' >&2
  exit 2
fi

# Flutter owns the platform runners. This is intentionally separate from the
# source scaffold so the exact stable SDK can generate its current templates.
flutter create \
  --no-pub \
  --project-name supercalculator_next_era \
  --org com.supercalc \
  --platforms=android,ios,windows,linux,macos,web \
  "${FLUTTER_DIR}"

# `flutter create` owns the runners, so the custom Android launch artwork (the
# Android 12+ animated splash and the legacy launch background) is re-applied
# afterwards instead of being committed inside the generated folder.
python3 "${ROOT_DIR}/tool/prepare_flutter_android.py"
python3 "${ROOT_DIR}/tool/apply_launch_art.py"

# Match the packaged runners, not the framework's generic art.
cp "${ROOT_DIR}/SuperCalculator.ico" "${FLUTTER_DIR}/windows/runner/resources/app_icon.ico"
for target in ios macos; do
  cp -R "${FLUTTER_DIR}/assets/branding/$target/AppIcon.appiconset/." \
    "${FLUTTER_DIR}/$target/Runner/Assets.xcassets/AppIcon.appiconset/"
done

printf '\nPlatform folders generated. Review the diff before committing.\n'
