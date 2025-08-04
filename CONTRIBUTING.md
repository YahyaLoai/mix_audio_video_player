# Contributing to Mix Audio Video Player

Thank you for your interest in contributing to Mix Audio Video Player! This document provides guidelines for contributing to this project.

## Getting Started

1. **Fork the repository**
   - Click the "Fork" button on the GitHub repository page
   - Clone your forked repository to your local machine

2. **Set up development environment**
   ```bash
   git clone https://github.com/YahyaLoai/mix_audio_video_player.git
   cd mix_audio_video_player
   flutter pub get
   ```

3. **Create a new branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

## Development Guidelines

### Code Style
- Follow Dart/Flutter style guidelines
- Use meaningful variable and function names
- Add comments for complex logic
- Keep functions small and focused

### Testing
- Write tests for new features
- Ensure all existing tests pass
- Add integration tests for UI changes
- Test on multiple platforms if applicable

### Documentation
- Update README.md if adding new features
- Add inline comments for complex code
- Update CHANGELOG.md for new releases

## Making Changes

1. **Make your changes**
   - Implement your feature or fix
   - Add tests for your changes
   - Update documentation as needed

2. **Run tests**
   ```bash
   flutter test
   ```

3. **Check code quality**
   ```bash
   flutter analyze
   ```

4. **Commit your changes**
   ```bash
   git add .
   git commit -m "feat: add new feature description"
   ```

## Commit Message Format

Use conventional commit format:
- `feat:` for new features
- `fix:` for bug fixes
- `docs:` for documentation changes
- `style:` for code style changes
- `refactor:` for code refactoring
- `test:` for test changes
- `chore:` for maintenance tasks

## Submitting Changes

1. **Push your changes**
   ```bash
   git push origin feature/your-feature-name
   ```

2. **Create a Pull Request**
   - Go to your forked repository on GitHub
   - Click "New Pull Request"
   - Select your feature branch
   - Fill out the PR template

## Pull Request Guidelines

### PR Title
- Use conventional commit format
- Be descriptive but concise

### PR Description
- Describe what the PR does
- Include any breaking changes
- Add screenshots for UI changes
- Reference related issues

### Checklist
- [ ] Code follows style guidelines
- [ ] Tests pass
- [ ] Documentation updated
- [ ] No breaking changes (or documented)
- [ ] Self-review completed

## Review Process

1. **Automated checks** must pass
2. **Code review** by maintainers
3. **Address feedback** if requested
4. **Merge** when approved

## Reporting Issues

### Bug Reports
- Use the bug report template
- Include steps to reproduce
- Add error logs if applicable
- Specify platform and version

### Feature Requests
- Use the feature request template
- Describe the use case
- Explain why it's needed
- Suggest implementation if possible

## Getting Help

- **Issues**: Use GitHub Issues for bugs and feature requests
- **Discussions**: Use GitHub Discussions for questions
- **Documentation**: Check README.md and inline comments

## Code of Conduct

- Be respectful and inclusive
- Focus on the code, not the person
- Help others learn and grow
- Follow the project's coding standards

## License

By contributing to this project, you agree that your contributions will be licensed under the MIT License.

Thank you for contributing to Mix Audio Video Player! 🎉 