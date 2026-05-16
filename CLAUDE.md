# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

MicroVibe is a TikTok-style short video app built with Flutter using Clean Architecture principles. It targets Android, iOS, Web, and Desktop (Windows/macOS/Linux).

**Backend**: Go backend at `../microvibe-go` (workspace: `haowei703/microvibe-go`). Full OpenAPI spec at `../microvibe-go/openapi.json`.
- Local dev URL: `http://localhost:8080`
- Production URL: `https://api.microvibe.com`
- Authentication: JWT Bearer Token stored in `flutter_secure_storage`

**Flutter version**: `stable` (managed by FVM — always prefix `flutter` commands with `fvm`)

## Build & Development Commands

```bash
# Install dependencies
fvm flutter pub get

# Code generation (freezed, json_serializable, retrofit, injectable)
fvm dart run build_runner build --delete-conflicting-outputs

# Watch mode during development
fvm dart run build_runner watch --delete-conflicting-outputs

# Clean and rebuild
fvm flutter clean && fvm flutter pub get && fvm dart run build_runner build --delete-conflicting-outputs

# Format code
fvm dart format .

# Lint
fvm flutter analyze

# Run tests
fvm flutter test

# Run a single test file
fvm flutter test test/path/to/test_file.dart
```

Makefile shortcuts: `make clean`, `make format`, `make lint`, `make generate`, `make generate-watch`

## Architecture

### Clean Architecture Structure

Strict layer separation with a one-way dependency:

```
Domain Layer (pure Dart, no Flutter)
  ← implemented by
Data Layer (models, datasources, repo impls)
  ← consumed by
Presentation Layer (BLoC, pages, widgets)
```

**CRITICAL Dependency Flow:**
```
DataSource → Repository → UseCase → BLoC → UI
```
- **BLoC MUST ONLY depend on UseCases, NEVER directly on Repositories**
- **UseCases are the ONLY entry point to the Domain layer from Presentation**

### Functional Error Handling

All repository methods return `Task<Either<Failure, T>>` from the `dartz` package:
- `Task<T>` wraps async operations functionally
- `Either<Failure, T>` carries success (`Right<T>`) or failure (`Left<Failure>`)
- Chain with `.map()`, `.flatMap()` — **do not use `.then()` with `run()` inline**
- Failures live in `lib/core/error/failures.dart`

### Dependency Injection

Uses `get_it` + `injectable`. `configureDependencies()` in `main()` calls `getIt.init()` which runs the generated `injection.config.dart`.

- Annotate singletons/factories with `@lazySingleton`, `@singleton`, `@injectable`
- DI modules (non-class providers) annotated with `@module` in `lib/core/di/` and `lib/core/network/http_client.dart`
- After adding/changing DI annotations, run code generation
- Access registered instances via `getIt<MyType>()`

### State Management

**BLoC Pattern (`flutter_bloc ^9.1.1`):**
- Every feature has its own BLoC under `features/<feature>/presentation/bloc/`
- Use `Equatable` for all events and states
- BlocProvider wraps pages; use `BlocBuilder`/`BlocConsumer`/`BlocListener` in widgets

### Import Convention

**All imports MUST be absolute package imports:**
```dart
// ✅ CORRECT
import 'package:microvibe/core/network/http_client.dart';

// ❌ WRONG
import '../../../core/network/http_client.dart';
```

## Routing

Platform-split routing in `lib/app/router/`:
- `MobileRouter` — used on Android/iOS
- `DesktopRouter` — used on Windows/macOS/Linux/Web
- `AppRouter` — unified facade that delegates to the right router based on `PlatformUtils.isMobile`

Route constants are defined in `lib/app/router/route_paths.dart` as `RoutePath` objects (name, path, isNeedLogin).

## Network Layer

All HTTP infrastructure lives in `lib/core/network/`:

```
lib/core/network/
├── http_client.dart          # @module: Dio factory (base URL, timeouts, interceptors, X-Platform header)
├── network_info.dart         # NetworkInfo interface + impl using internet_connection_checker_plus
├── interceptors/
│   ├── auth_interceptor.dart # Injects Bearer Token from flutter_secure_storage
│   └── response_interceptor.dart # Unwraps ApiResponse wrapper, maps HTTP errors to Failures
├── api_response.dart         # @freezed ApiResponse<T> — generic API envelope
├── page_data.dart            # @freezed PageData<T> — paginated list (list, total, page, pageSize)
└── auth_response.dart        # @freezed AuthResponse
```

Retrofit API services live per-feature under `lib/features/<feature>/data/datasources/`. Add new endpoints there, not in `lib/core/`.

### Token Management

`lib/core/storage/secure_token_manager.dart` handles JWT storage via `FlutterSecureStorage`. It is injectable; use it through DI rather than creating instances manually.

## Theme System

- Light and dark themes: `lib/app/theme/app_theme.dart`
- Theme state: `ThemeCubit` (persisted with SharedPreferences)
- Colors: `lib/app/theme/colors/app_colors.dart` — TikTok Red (`#FF3B5C`) and TikTok Cyan (`#00F2EA`)
- Material 3 design system

**Responsive sizing with `flutter_screenutil`:**
- Mobile design size: 402×874 (not the old 375×812)
- Desktop/Web design size: 1440×900
- Use `.w`, `.h`, `.sp`, `.r` extensions everywhere for sizes

**Theme-aware widgets:**
```dart
final isDark = Theme.of(context).brightness == Brightness.dark;
final color = isDark ? AppColors.darkPrimary : AppColors.lightPrimary;
```

## Features

### Implemented features

- `auth` — login, register, OAuth, logout; AuthBloc handles app startup auth state
- `video` — full CRUD, feed, hot, following feed, like/favorite, upload, draft (local Hive)
- `home` — video feed page (PageView), navigation BLoC
- `comment` — CRUD comments/replies
- `message` — conversations, chat
- `live` — live stream CRUD, join/leave, like
- `notification` — domain entities only
- `search` — (in progress)
- `profile` — settings page
- `admin` — video audit
- `portal` — entry BLoC for routing after auth

### Adding a New Feature

1. Create `lib/features/<feature_name>/` with the three-layer structure:
   ```
   domain/
     entities/, repositories/, usecases/
   data/
     models/, datasources/, repositories/
   presentation/
     bloc/, pages/, widgets/
   ```
2. Implement bottom-up: Domain entity → Repository interface → UseCase → Data model → Datasource → Repository impl → BLoC → UI
3. Register DI with `@injectable`/`@lazySingleton` annotations, then run code generation

## Code Generation

After any change to `@freezed` models, `@RestApi` services, or `@injectable` annotations:

```bash
fvm dart run build_runner build --delete-conflicting-outputs
```

**`build.yaml` config:**
- Freezed uses `generic_argument_factories: true` and `use_freezed3: true`

**Known dependency constraints:**
- `get_it` pinned to `^8.3.0` (injectable requires `<9.0.0`)

## Video Playback

Uses `media_kit` + `media_kit_video` + `media_kit_libs_video` (not `video_player`). On desktop, `MediaKit.ensureInitialized()` must be called before `runApp()`.

## Multi-platform Notes

| Feature | Android | iOS | Web | Desktop |
|---------|---------|-----|-----|---------|
| `media_kit` video | ✅ | ✅ | ✅ | ✅ |
| `image_picker` | ✅ | ✅ | ✅ | ⚠️ limited |
| `flutter_secure_storage` | ✅ | ✅ | ✅ | ✅ |
| `window_manager` | ❌ | ❌ | stub | ✅ |

Desktop-only packages (`window_manager`, `dart:io`) are conditionally imported with stubs in `lib/core/stubs/` to prevent Web build failures.

## Key Shared Utilities

- `lib/core/utils/platform_utils.dart` — `PlatformUtils.isMobile`, `.isDesktop`, `.isWeb`, etc.
- `lib/core/utils/logger_utils.dart` — `AppLogger` (wraps `logger` package)
- `lib/core/utils/toast_utils.dart` — global toast (initialized via `ToastUtils.init(ctx)` in the root overlay)
- `lib/shared/widgets/` — `PrimaryButton`, `IconButtonWidget`, `CustomTextField`, `LoadingIndicator`, `VideoCard`, `NetworkErrorPlaceholder`

## Chinese Language

All user-facing strings are in Chinese (Simplified). Keep this consistent when adding features.
