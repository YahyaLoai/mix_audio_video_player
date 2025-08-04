#!/bin/bash

# Mix Audio Video Player Deployment Script
# This script helps deploy the package to GitHub and pub.dev

set -e

echo "🚀 Starting deployment process..."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if we're in the right directory
if [ ! -f "pubspec.yaml" ]; then
    print_error "pubspec.yaml not found. Please run this script from the project root."
    exit 1
fi

# Step 1: Analyze the project
print_status "Analyzing project..."
flutter analyze

# Step 2: Run tests
print_status "Running tests..."
flutter test

# Step 3: Check package score
print_status "Checking package score..."
dart pub global activate pana
pana --no-warning --exit-code-threshold 90

# Step 4: Build example
print_status "Building example..."
cd example
flutter pub get
flutter build web --release
cd ..

# Step 5: Git operations
print_status "Preparing git repository..."

# Check if git is initialized
if [ ! -d ".git" ]; then
    print_status "Initializing git repository..."
    git init
fi

# Add all files
git add .

# Check if there are changes to commit
if git diff --staged --quiet; then
    print_warning "No changes to commit."
else
    # Get current version from pubspec.yaml
    VERSION=$(grep 'version:' pubspec.yaml | sed 's/version: //')
    
    print_status "Committing changes with version $VERSION..."
    git commit -m "feat: release version $VERSION

- Advanced video and audio player for Flutter
- Automatic synchronization between video and audio
- Support for local files and remote URLs
- Playback speed control
- Comprehensive test suite
- English documentation"
fi

# Step 6: Push to GitHub
print_status "Pushing to GitHub..."
if git remote get-url origin > /dev/null 2>&1; then
    git push origin main
    print_status "Successfully pushed to GitHub!"
else
    print_warning "No remote origin found. Please add your GitHub repository:"
    echo "git remote add origin https://github.com/YahyaLoai/mix_audio_video_player.git"
    echo "git push -u origin main"
fi

# Step 7: Create GitHub release
print_status "Creating GitHub release..."
VERSION=$(grep 'version:' pubspec.yaml | sed 's/version: //')

# Check if gh CLI is installed
if command -v gh &> /dev/null; then
    print_status "Creating release v$VERSION..."
    gh release create "v$VERSION" \
        --title "Release v$VERSION" \
        --notes "## What's New

- Advanced video and audio player for Flutter
- Automatic synchronization between video and audio streams
- Support for local files and remote URLs
- Playback speed control (0.5x to 2.0x)
- Comprehensive test suite
- English documentation
- Example application included

## Installation

\`\`\`yaml
dependencies:
  mix_audio_video_player: ^$VERSION
\`\`\`

## Usage

\`\`\`dart
import 'package:mix_audio_video_player/mix_audio_video_player.dart';

MyVideoPlayer(
  videoUrl: 'https://example.com/video.mp4',
  audioUrl: 'https://example.com/audio.mp3',
  onPlayingChanged: (playing) {
    print('Video is playing: \$playing');
  },
)
\`\`\`"
else
    print_warning "GitHub CLI (gh) not found. Please create release manually:"
    echo "1. Go to https://github.com/YahyaLoai/mix_audio_video_player/releases"
    echo "2. Click 'Create a new release'"
    echo "3. Tag: v$VERSION"
    echo "4. Title: Release v$VERSION"
    echo "5. Copy content from CHANGELOG.md"
fi

# Step 8: Publish to pub.dev
print_status "Preparing to publish to pub.dev..."
print_warning "Do you want to publish to pub.dev? (y/n)"
read -r response

if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    print_status "Publishing to pub.dev..."
    dart pub publish
    
    print_status "✅ Successfully published to pub.dev!"
    print_status "Package URL: https://pub.dev/packages/mix_audio_video_player"
else
    print_status "Skipping pub.dev publication."
fi

# Step 9: Final status
print_status "🎉 Deployment completed!"
print_status "Next steps:"
echo "1. Check GitHub repository: https://github.com/YahyaLoai/mix_audio_video_player"
echo "2. Check pub.dev: https://pub.dev/packages/mix_audio_video_player"
echo "3. Share on social media and Flutter communities"
echo "4. Monitor issues and pull requests"

print_status "Thank you for using Mix Audio Video Player! 🚀" 