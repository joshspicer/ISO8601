# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a watchOS application project built in Swift using SwiftUI. The app displays ISO8601 UTC time through Watch complications.

**Key Details:**
- Target: watchOS 11.4+
- Language: Swift 5.0
- Framework: SwiftUI
- Development Team: N7C8DEK852
- Target Device Family: Apple Watch (4)

## Project Structure

```
ISO8601 Watch App/
├── ISO8601App.swift          # Main app entry point
├── ContentView.swift         # Primary view showing ISO8601 UTC time
├── ComplicationController.swift # Watch complication data source
└── Assets.xcassets/         # App icons and assets
```

## Build Commands

Build the project:
```bash
xcodebuild -scheme "ISO8601 Watch App" -configuration Debug
```

Build for release:
```bash
xcodebuild -scheme "ISO8601 Watch App" -configuration Release
```

Clean build folder:
```bash
xcodebuild clean -scheme "ISO8601 Watch App"
```

## Development Workflow

1. Open `ISO8601.xcodeproj` in Xcode for development
2. Use the watchOS Simulator for testing
3. The app supports SwiftUI Previews for rapid iteration

## Architecture Notes

- Simple SwiftUI app structure with `@main` entry point
- Uses standard watchOS app lifecycle
- SwiftUI Preview support enabled
- Asset catalog includes app icons and accent colors

## Watch Complications

The app includes Watch complications that display ISO8601 UTC time:

- **ComplicationController.swift**: Implements `CLKComplicationDataSource` protocol
- Supports all major complication families (modular, utilitarian, circular, graphic, etc.)
- Updates every minute with current UTC time in ISO8601 format
- Timeline management with 60-minute lookhead for optimal performance

### Complication Setup

The project is pre-configured with:
- `INFOPLIST_KEY_CLKComplicationPrincipalClass` set to `$(PRODUCT_MODULE_NAME).ComplicationController`

To add complications on Watch:
1. Long press Watch face → Edit → Complications
2. Tap a complication slot
3. Find "ISO8601" in the list and select it