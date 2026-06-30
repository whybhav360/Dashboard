#!/bin/bash

# Exit on error
set -e

# Clone Flutter if it doesn't exist
if [ ! -d "flutter" ]; then
  echo "Installing Flutter SDK..."
  git clone https://github.com/flutter/flutter.git -b stable --depth 1
fi

# Add Flutter to path
export PATH="$PATH:`pwd`/flutter/bin"

# Enable web support
flutter config --enable-web

# Build for web
echo "Building Flutter Web..."
flutter build web --release

echo "Build complete!"
