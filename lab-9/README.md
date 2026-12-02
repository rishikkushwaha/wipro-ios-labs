# Lab 9 - Project Configuration Audit

## R1 - Project Configuration

The project configuration defines:

- Application target: ConfigurationAudit
- Bundle identifier: com.rishikk.wipro.configurationaudit
- Marketing version: 1.0
- Build number: 1
- Deployment target: iOS 17.0
- Signing style: Automatic
- Device family: iPhone
- Supported orientation: Portrait

The application reads available configuration values from
Bundle.main and the generated Info.plist.

The actual signing identity and provisioning profile are
managed by Xcode and depend on the build environment.

## R2 - Info.plist and Privacy

The project generates its Info.plist.

Relevant properties:
- CFBundleDisplayName
- CFBundleIdentifier
- CFBundleShortVersionString
- CFBundleVersion
- MinimumOSVersion
- UISupportedInterfaceOrientations

No camera, microphone, location, contacts or photo-library
permissions are requested.

No sensitive privacy usage descriptions are necessary.

## R3 - Application Feature

The application includes an interactive project configuration
audit dashboard and checklist.

The feature does not require sensitive permissions.

## R4 - Permission Handling

The application does not request sensitive permissions.

Therefore, permission prompts and denied-permission flows
are not applicable.

If a future faculty-approved feature requires permission,
the app must explain its purpose and handle denial gracefully.

## R5 - Configuration Scope

### Project-level settings

Shared defaults:
- Swift language version.
- Project-wide build settings.

### Target-level settings

Application-specific settings:
- PRODUCT_BUNDLE_IDENTIFIER
- PRODUCT_NAME
- TARGETED_DEVICE_FAMILY
- CODE_SIGN_STYLE
- INFOPLIST_KEY values
- IPHONEOS_DEPLOYMENT_TARGET

### Build-configuration settings

Debug and Release configurations can have different:
- Optimization levels.
- Active compilation conditions.
- Debug information formats.
- Code signing settings.

MARKETING_VERSION identifies the application version.
CURRENT_PROJECT_VERSION identifies its build number.

## Verification

Inspect Xcode build settings:

xcodebuild -showBuildSettings

Inspect generated Info.plist:

/usr/libexec/PlistBuddy -c Print \
build/Build/Products/Debug-iphonesimulator/ConfigurationAudit.app/Info.plist
