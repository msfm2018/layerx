# Changelog

## [1.2.4]

### Fixed
- Fixed modal barrier pointer handling so taps outside a non-dismissible dialog no longer pass through to widgets underneath.
- Ensured outside taps dismiss dialogs only when `barrierDismissible` is enabled.

### Tests
- Added widget tests for default non-dismissible behavior and explicitly enabled outside-tap dismissal.


## [1.2.3]

### Added
- Added `LayerX.dialog` for standard Material `AlertDialog` presentation managed by LayerX.
- Added a dialog builder for fully customized layouts and an `actionsBuilder` that exposes the dialog context for result-aware dismissal.
- Added dialog layout options for padding, shape, color, elevation, scrolling, and barrier dismissal.
- Added widget tests and an example for standard and custom dialog usage.

## [1.2.2]

### Added
- Added `barrierDismissible` to `LayerX.confirm`, `LayerX.show`, `LayerX.alert`, `LayerX.input`, `LayerX.bottomSheet`, and `LayerX.actionSheet` to control dismissal when tapping the modal barrier. Defaults to `true` for backward compatibility.

## [1.2.1]

### Added
- Added `barrierDismissible` to `LayerX.custom` to control whether tapping the modal barrier closes the dialog. Defaults to `true` for backward compatibility. Explicit dismissal remains available.

### Fixed
- Prevented repeated dismiss calls from starting overlapping close animations.


## [1.2.0] - 2026-10-28

### Fixed
- Fixed yellow text underline issue on `Toast`, `Dialog`, `Loading`, `Progress`, and `Notification` components by wrapping overlay entries with `Material`.
- Resolved missing text style context in standalone `OverlayEntry` popups.

### Added
- Added support for passing `BuildContext` to `toast` to allow auto-adaptation with current `ThemeData` (e.g., `theme.colorScheme.surface` and `onSurface`).

### Changed
- Improved toast container styling with dynamic background, border colors, and modern rounded corners.

## [1.1.0] - 2026-10-26

### Fixed
- Removed the dependency on Material UI and refactored the implementation to use `package:flutter/widgets.dart`.
- Improved cross-platform compatibility by keeping the core library independent of Material and Cupertino UI frameworks.
- Reduced unnecessary UI framework dependencies and improved compatibility with custom UI implementations.
- Improved framework neutrality for Flutter Web, desktop, mobile, and embedded applications.

## [1.0.2] - 2026-10-21
### Fixed 
## [1.0.1] - 2026-06-05

### Fixed & Improved

- Added support for chaining existing `builder` in `MaterialApp` / `MaterialApp.router`.
- Provided two initialization methods for maximum compatibility:
  - `LayerX.init()` – for projects that already use a `builder` (MediaQuery, ScreenUtil, etc.).
  - `LayerX.wrapper()` – cleaner approach when you prefer not to modify `MaterialApp.builder`.

**Example Usage:**

```dart
// Method 1: Using init() with builder chaining (when you have other builders)
builder: LayerX.init(
  builder: (context, child) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: MediaQuery.of(context).textScaler.clamp(
          minScaleFactor: 0.8,
          maxScaleFactor: 1.6,
        ),
      ),
      child: child!,
    );
  },
),

// Method 2: Using wrapper() - Recommended for cleaner code
home: LayerX.wrapper(
  child: const HomePage(),
),
## [1.0.0] - 2026-06-02

### 🎉 Initial Release

### ✨ Features
- Global overlay management based on `Overlay`
- Modal stack system with automatic back button handling
- Future-based API for all dialogs (await support)

### 💬 Dialogs
- `show` – simple alert dialog
- `confirm` – confirmation dialog with boolean result
- `alert` – semantic alias for alert dialog
- `input` – input dialog with text return
- `custom` – fully customizable dialog with generic result

### 📱 Sheets
- `bottomSheet` – customizable bottom sheet
- `actionSheet` – selectable action list with index result

### 🍞 Toast & Notification
- `toast` – animated toast (bottom / center)
- `toastSimple` – lightweight legacy toast
- `notification` – top notification message

### ⏳ Loading & Progress
- `loading` / `dismissLoading` – loading indicator with reference counting
- `wrapLoading` – auto loading wrapper for async tasks
- `progress` / `dismissProgress` – progress indicator

### ⚙️ Configuration
- `config` – control loading delay and minimum display duration

### 🧩 Other
- `dismiss` – close modal with result
- `dismissAll` – clear all overlay entries


