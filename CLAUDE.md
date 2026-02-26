# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Demo iOS SwiftUI app with Datadog integration (RUM, Crash Reporting, Logs). Buttons verify Datadog tracking: trigger log, trigger non-fatal error, trigger fatal error. Performance views test RUM action tracking and auto-instrumented network monitoring.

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
- `Podfile` — CocoaPods deps: `DatadogCore`, `DatadogRUM`, `DatadogCrashReporting`, `DatadogLogs`
- `CrashlyticsCheck/` — App source:
  - `CrashlyticsCheckApp.swift` — SwiftUI @main entry with AppDelegate adapter
  - `AppDelegate.swift` — Datadog SDK initialization (Core, RUM, CrashReporting, Logs)
  - `ContentView.swift` — UI with three test buttons (log, non-fatal error, fatal crash)
  - `NetworkTestView.swift` — Network request test (auto-instrumented by Datadog RUM)
  - `HeavyComputationView.swift` — CPU-intensive task with RUM custom action tracking
  - `ImageLoadingView.swift` — Batch image loading with RUM custom action tracking

## Datadog Setup

- Site: `.ap1` (Asia-Pacific)
- Client token and RUM App ID configured in `AppDelegate.swift`
- SDK initializes in `AppDelegate.application(_:didFinishLaunchingWithOptions:)`
- dSYM upload for symbolicated crash reports handled via `datadog-ci` in CI/CD (not local builds)

## Key Behaviors

- Fatal crash reports appear in Datadog after app restart (uploaded on next launch)
- Non-fatal errors and logs appear within minutes in RUM Error Tracking / Logs Explorer
- Network requests auto-tracked by Datadog RUM (no manual instrumentation needed)
- Custom actions (heavy computation, image loading) tracked via `RUMMonitor.shared().startAction/stopAction`
