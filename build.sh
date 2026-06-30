#!/bin/bash

# Exit on error
set -e

# Clone Flutter if it doesn't exist
if [ ! -d "flutter" ]; then
  echo "Installing Flutter SDK..."
  git clone https://github.com/flutter/flutter.git -b stable
fi

# Add Flutter to path
export PATH="$PATH:`pwd`/flutter/bin"

# Upgrade Flutter and check version
flutter upgrade
flutter doctor

# Build for web
echo "Building Flutter Web..."
flutter build web --release --web-renderer html

echo "Build complete!"
