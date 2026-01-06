# Setup Guide

## Quick Start

1. **Install Dependencies**
   ```bash
   flutter pub get
   ```

2. **Generate Isar Code**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```
   
   Or use the provided scripts:
   - **Windows**: `build_runner.bat`
   - **Linux/Mac**: `chmod +x build_runner.sh && ./build_runner.sh`

3. **Run the App**
   ```bash
   flutter run
   ```

## Important Notes

### Code Generation Required

The app uses **Isar** for local database, which requires code generation. The following files will be automatically generated:

- `lib/data/models/student_entity.g.dart`
- `lib/data/models/session_entity.g.dart`
- `lib/data/models/user_entity.g.dart`

**You MUST run `build_runner` before the app will compile.**

### First Run

1. The app starts with a **Splash Screen** (3 seconds)
2. Navigate to **Signup** to create your first account
3. After signup, you'll be automatically logged in
4. Start adding students and sessions to see dynamic calculations

### Testing the App

1. **Create Account**: Use Signup screen
2. **Add Students**: Go to Students tab → Add button
3. **View Dashboard**: See dynamic statistics
4. **Check Revenue**: View monthly revenue calculations

## Troubleshooting

### Build Errors

If you see errors about missing `.g.dart` files:
```bash
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

### Isar Database Issues

If database errors occur:
- Delete the app and reinstall
- Or clear app data from device settings

### Import Errors

Make sure all dependencies are installed:
```bash
flutter pub get
```

## Project Structure

```
lib/
├── core/           # Shared utilities, theme, widgets
├── domain/         # Business logic & models
├── data/           # Data layer & repositories
├── features/       # Feature modules
└── di/            # Dependency injection
```

## Architecture

- **Clean Architecture**: Separation of concerns
- **Bloc (Cubit)**: State management
- **GetIt**: Dependency injection
- **Isar**: Local database
- **GoRouter**: Navigation

## Next Steps

1. Run `build_runner` to generate code
2. Run the app
3. Create an account
4. Start using the app!

For more details, see [README.md](README.md)

