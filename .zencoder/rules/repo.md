---
description: Repository Information Overview
alwaysApply: true
---

# Salon Booking App (my_app) Information

## Summary
A Flutter application designed for salon booking, featuring a modern architecture with state management provided by Riverpod and backend services integrated via Supabase. The project uses code generation for models (Freezed) and providers (Riverpod Generator).

## Structure
- **android/**, **ios/**, **linux/**, **macos/**, **web/**, **windows/**: Platform-specific configuration and native code for Flutter.
- **lib/**: Main application source code.
    - **models/**: Data models using `freezed` and `json_serializable`.
    - **providers/**: State management logic using `flutter_riverpod` and `riverpod_generator`.
    - **repositories/**: Data access layer interacting with Supabase.
    - **screens/**: UI implementation and screen widgets.
    - **main.dart**: Application entry point and initialization.
- **test/**: Unit and widget tests for the application.
- **supabase_schema.sql**: Database schema definition for Supabase.

## Language & Runtime
**Language**: Dart  
**Version**: SDK ^3.10.1  
**Build System**: Flutter Build System  
**Package Manager**: pub

## Dependencies
**Main Dependencies**:
- `supabase_flutter`: ^2.12.0 (Backend services)
- `flutter_riverpod`: ^3.1.0 (State management)
- `riverpod_annotation`: ^4.0.0
- `freezed_annotation`: ^3.1.0
- `json_annotation`: ^4.9.0
- `cupertino_icons`: ^1.0.8

**Development Dependencies**:
- `flutter_test`: sdk: flutter
- `flutter_lints`: ^6.0.0
- `build_runner`: ^2.10.4 (Code generation)
- `riverpod_generator`: ^4.0.0+1
- `freezed`: ^3.2.3
- `json_serializable`: ^6.11.2

## Build & Installation

### Installation
```bash
flutter pub get
```

### Code Generation
Since the project uses Freezed and Riverpod Generator, run:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Build Commands
```bash
# Android
flutter build apk
# iOS
flutter build ios
# Web
flutter build web
```

## Testing

**Framework**: flutter_test
**Test Location**: `test/`
**Naming Convention**: `*_test.dart`
**Configuration**: Standard Flutter test configuration in `pubspec.yaml`.

**Run Command**:
```bash
flutter test
```

## Operations & Usage
- **Static Analysis**: `flutter analyze`
- **Formatting**: `dart format .`
- **Supabase Setup**: The project connects to a Supabase instance initialized in `lib/main.dart`. Database schema is available in `supabase_schema.sql`.
