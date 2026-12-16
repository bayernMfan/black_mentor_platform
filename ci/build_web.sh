#!/bin/sh
set -eu
root=$(CDPATH= cd -- "$(dirname "$0")/.." && pwd)
cd "$root"
flutter pub get
cd apps/black_mentor_platform
flutter build web --release --base-href "${1:?base href required}"
