#!/usr/bin/env bash
set -euo pipefail
# Generate Flutter's official platform runners when the repository is cloned.
flutter create --platforms=android,web --project-name=soko_mbao .
