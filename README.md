# WeChat iPad Login Tweak

This is a jailbreak tweak project for enabling iPad-style login functionality in WeChat on iOS 16.2 with Dopamine.

## Project Structure

- src/ - JavaScript source files (simulator implementation)
- 	weak/ - Theos tweak files (Logos syntax)
- .github/workflows/build.yml - GitHub Actions workflow for automatic .deb package building

## Building

To build this project:

1. **Prerequisites**:
   - iOS 16.2 jailbroken device with Dopamine
   - Theos development environment installed
   - Properly configured SDK for iOS 16.2

2. **Build Process**:
   `ash
   cd tweak/
   make clean
   make package
   `

3. **Installation**:
   - Install the generated .deb file on your jailbroken device
   - Respring or restart the device
   - Enable the tweak in Settings → General → Profiles & Device Management

## GitHub Actions

This project includes a GitHub Actions workflow that automatically builds .deb packages when code is pushed to the master branch.

## Important Notes

- This is a simulation project for educational purposes
- Actual implementation requires WeChat's internal class names from class-dump
- The actual tweak would need to be signed for distribution
- Use at your own risk on jailbroken devices

## License

MIT License
