# Deployment Guide

This guide explains how to deploy the Mix Audio Video Player package to GitHub and pub.dev.

## GitHub Deployment

### 1. Initialize Git Repository

```bash
# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "feat: initial commit - advanced video and audio player"

# Add remote repository (replace with your GitHub repo URL)
git remote add origin https://github.com/YahyaLoai/mix_audio_video_player.git

# Push to GitHub
git push -u origin main
```

### 2. Create GitHub Repository

1. Go to [GitHub](https://github.com)
2. Click "New repository"
3. Name it `mix_audio_video_player`
4. Make it public
5. Don't initialize with README (we already have one)
6. Click "Create repository"

### 3. Set up GitHub Actions (Optional)

Create `.github/workflows/ci.yml`:

```yaml
name: CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest

    steps:
    - uses: actions/checkout@v3
    
    - uses: subosito/flutter-action@v2
      with:
        flutter-version: '3.16.0'
        channel: 'stable'
    
    - run: flutter pub get
    
    - run: flutter analyze
    
    - run: flutter test
    
    - run: flutter build web
```

### 4. Create Release

1. Go to your GitHub repository
2. Click "Releases" → "Create a new release"
3. Tag version: `v0.0.1`
4. Release title: `Initial Release`
5. Description: Copy from CHANGELOG.md
6. Upload any assets if needed
7. Click "Publish release"

## Pub.dev Deployment

### 1. Prepare for Publishing

```bash
# Analyze the package
flutter analyze

# Run tests
flutter test

# Check package score
dart pub global activate pana
pana --no-warning
```

### 2. Publish to pub.dev

```bash
# Login to pub.dev (if not already logged in)
dart pub login

# Publish the package
dart pub publish
```

### 3. Verify Publication

1. Go to [pub.dev](https://pub.dev)
2. Search for your package name
3. Verify all information is correct

## Documentation Deployment

### 1. GitHub Pages (Optional)

1. Go to repository Settings
2. Scroll to "Pages" section
3. Source: "Deploy from a branch"
4. Branch: `main` / `/docs`
5. Click "Save"

### 2. Create Documentation Site

Create `docs/index.html`:

```html
<!DOCTYPE html>
<html>
<head>
    <title>Mix Audio Video Player Documentation</title>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
</head>
<body>
    <div class="container mt-5">
        <h1>Mix Audio Video Player</h1>
        <p>Advanced video and audio player for Flutter</p>
        <a href="https://pub.dev/packages/mix_audio_video_player" class="btn btn-primary">View on pub.dev</a>
    </div>
</body>
</html>
```

## Maintenance

### 1. Regular Updates

- Keep dependencies updated
- Monitor for security vulnerabilities
- Update documentation as needed
- Respond to issues and pull requests

### 2. Version Management

- Follow semantic versioning
- Update CHANGELOG.md for each release
- Tag releases on GitHub
- Update pubspec.yaml version

### 3. Community Management

- Respond to issues promptly
- Review pull requests
- Maintain code quality
- Update documentation

## Troubleshooting

### Common Issues

1. **Git push fails**: Check your GitHub credentials
2. **pub.dev publish fails**: Ensure you're logged in and package is valid
3. **Tests fail**: Fix any failing tests before publishing
4. **Analysis warnings**: Address all warnings before publishing

### Getting Help

- Check [Flutter documentation](https://flutter.dev/docs)
- Review [pub.dev publishing guide](https://dart.dev/tools/pub/publishing)
- Use GitHub Issues for package-specific problems

## Next Steps

After successful deployment:

1. **Promote your package**: Share on social media, Flutter communities
2. **Monitor usage**: Check pub.dev analytics
3. **Gather feedback**: Encourage users to report issues
4. **Plan updates**: Based on user feedback and your roadmap

Good luck with your deployment! 🚀 