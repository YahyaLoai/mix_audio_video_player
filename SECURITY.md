# Security Policy

## Supported Versions

Use this section to tell people about which versions of your project are
currently being supported with security updates.

| Version | Supported          |
| ------- | ------------------ |
| 0.0.x   | :white_check_mark: |

## Reporting a Vulnerability

If you discover a security vulnerability within this project, please send an email to [INSERT EMAIL]. All security vulnerabilities will be promptly addressed.

### What to include in your report:

- **Description**: A clear description of the vulnerability
- **Steps to reproduce**: Detailed steps to reproduce the issue
- **Impact**: What could happen if this vulnerability is exploited
- **Suggested fix**: If you have any suggestions for fixing the issue
- **Environment**: OS, Flutter version, and any other relevant details

### What happens next:

1. **Acknowledgment**: You'll receive an acknowledgment within 48 hours
2. **Investigation**: We'll investigate the reported vulnerability
3. **Fix**: If confirmed, we'll work on a fix
4. **Release**: A security patch will be released
5. **Disclosure**: The vulnerability will be disclosed to the community

## Security Best Practices

When using this package, please follow these security best practices:

1. **Keep dependencies updated**: Regularly update your Flutter and package dependencies
2. **Validate inputs**: Always validate any user inputs or file paths
3. **Use HTTPS**: When loading remote media, always use HTTPS URLs
4. **Permissions**: Only request necessary permissions for your app
5. **Error handling**: Implement proper error handling to avoid information disclosure

## Known Security Considerations

- **File access**: The package may access local files. Ensure proper file permissions
- **Network access**: The package makes network requests for remote media
- **Audio session**: The package configures audio sessions which may affect other apps

## Contact

For security-related issues, please contact: [INSERT EMAIL]

For general support, please use GitHub Issues. 