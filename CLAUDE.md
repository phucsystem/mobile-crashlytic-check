# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Demo iOS SwiftUI app with Firebase Crashlytics integration. Three buttons verify Crashlytics tracking: trigger log, trigger non-fatal error, trigger fatal error.

## Build & Run

```bash
# Regenerate Xcode project (after changing project.yml)
xcodegen generate

# Install CocoaPods dependencies
pod install

# Build (always use .xcworkspace, not .xcodeproj)
xcodebuild -workspace CrashlyticsCheck.xcworkspace -scheme CrashlyticsCheck -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 16' build

# Run tests
xcodebuild -workspace CrashlyticsCheck.xcworkspace -scheme CrashlyticsCheck -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 16' test
```

## Project Structure

- `project.yml` — XcodeGen spec that generates `CrashlyticsCheck.xcodeproj`
- `Podfile` — CocoaPods deps: `FirebaseCrashlytics`, `FirebaseAnalytics`
- `CrashlyticsCheck/` — App source:
  - `CrashlyticsCheckApp.swift` — SwiftUI @main entry with AppDelegate adapter
  - `AppDelegate.swift` — `FirebaseApp.configure()` + Crashlytics setup
  - `ContentView.swift` — UI with three test buttons

## Firebase Setup

- `GoogleService-Info.plist` must be added to `CrashlyticsCheck/` (gitignored — not committed)
- Firebase initializes in `AppDelegate.application(_:didFinishLaunchingWithOptions:)`
- dSYM upload build phase needed for symbolicated crash reports in production

## Key Behaviors

- Fatal crash reports only appear in Firebase Console after app restart (uploaded on next launch)
- Non-fatal errors and logs appear within minutes
- Debug mode: add `-FIRDebugEnabled` as launch argument in Xcode scheme
