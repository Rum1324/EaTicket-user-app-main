# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

EaticketUserApp is a Flutter mobile application for ordering meals from cafeterias. It's a cross-platform app that supports iOS, Android, web, macOS, Windows, and Linux. The app integrates with Firebase for authentication and uses Go Router for navigation with a bottom navigation pattern.

## Key Architecture

### State Management
- **Riverpod** for state management using StateNotifier pattern
- Key providers in `lib/provider/`:
  - `user_provider.dart` - manages user authentication state
  - `meal_provider.dart` - handles meal data
  - `eaticket_provider.dart` - manages ticket data
  - `payment_status_provider.dart` - tracks payment status

### Navigation Structure
- Uses **Go Router** with StatefulShellRoute for bottom navigation
- Main routes defined in `lib/router/router.dart`:
  - `/order` - Order page (initial route)
  - `/menu` - Weekly menu view
  - `/my_eatickets` - User's purchased tickets
  - `/authentication` - Authentication screen
- Nested routes for order flow: order → payment → payment callback

### Authentication
- Firebase Auth with Google Sign-In
- Platform-specific auth services in `lib/service/auth_service/`
- Auth state managed via `UserProvider`
- Mock auth mode controlled by `AppConfig.skipAuth`

### Data Layer
- HTTP service (`lib/service/http_service.dart`) handles API communication
- Server address configurable in `lib/app_config.dart`
- Models in `lib/model/`: Eaticket, Menu, EaticketUser, etc.
- Mock data available for development/testing

### UI Structure
- Responsive design using ResponsiveFramework
- Custom widgets in `lib/widgets/common/`
- Screen-based organization in `lib/screen/`
- Material Design with custom theme in `lib/constants/custom_theme.dart`

## Common Development Commands

### Flutter Commands
```bash
# Install dependencies
flutter pub get

# Run the app (development)
flutter run

# Run for specific platform
flutter run -d chrome      # Web
flutter run -d ios         # iOS
flutter run -d android     # Android

# Build for production
flutter build apk          # Android APK
flutter build ios          # iOS
flutter build web          # Web

# Run tests
flutter test

# Analyze code
flutter analyze

# Clean build cache
flutter clean
```

### Development Configuration
- Main configuration in `lib/app_config.dart`
- Set `AppConfig.skipAuth = true` for development without authentication
- Server address configurable via `AppConfig.serverAddress`
- Mock user data available for testing

## Important Implementation Details

### Payment Flow
1. User selects meal → `NewOrderPage`
2. Proceeds to payment → `PaymentPage` 
3. Payment processed via external service
4. Polling for payment completion in `HTTPService.pollPaymentResult()`
5. Success callback → `PaymentCallbackFinishedOrderScreen`

### Authentication Flow
- Platform-specific auth services (mobile/web)
- Firebase ID token used for API authentication
- User state persisted via Riverpod providers

### Data Models
- `MenuMeal` - represents available meals with pricing tiers
- `Meal` - specific meal selection with size and price
- `Eaticket` - purchased meal ticket with QR code
- `EaticketUser` - user profile with auth tokens

### Error Handling
- HTTP errors displayed via SnackBar through `HTTPService.showSnackBar()`
- Debug logging via `dart:developer` log function
- Error boundaries in route configuration

## Dependencies to Note
- `flutter_riverpod` - State management
- `go_router` - Navigation and routing
- `firebase_auth` & `firebase_core` - Authentication
- `google_sign_in` - Google authentication
- `http` - API communication
- `responsive_framework` - Responsive UI
- `qr_flutter` - QR code generation for tickets
- `syncfusion_flutter_pdfviewer` - PDF viewing capability