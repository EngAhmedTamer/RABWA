# Quran Academy - Class & Revenue Management System

A production-ready Flutter application built with Clean Architecture, MVVM pattern, and modern UI/UX design.

## 🏗️ Architecture

- **Clean Architecture** (Presentation / Domain / Data layers)
- **Feature-based structure** for scalability
- **Repository Pattern** for data abstraction
- **Use Cases** for business logic
- **Dependency Injection** using GetIt
- **State Management** using Bloc (Cubit)
- **Navigation** using GoRouter

## 🎨 Design

- **Material 3** design system
- **Glassmorphism** effects with soft 3D depth
- **Brown & White** color scheme
- **Smooth animations** and transitions
- **Responsive layouts**

## 🚀 Features

### 1. Splash Screen
- 3-second splash with fade animation
- Placeholder image (replaceable)
- Auto-navigation to login

### 2. Authentication
- **Login Screen**: Email & Password validation
- **Signup Screen**: Name, Email, Password with validation
- Secure authentication flow

### 3. Dashboard
- **Dynamic calculations** from real data:
  - Total Students
  - Monthly Sessions Count
  - Monthly Hours
  - Monthly Revenue
  - Expired Subscriptions
  - Suspended Students
- Pull-to-refresh functionality

### 4. Students Management
- **List View**: All students with status indicators
- **Student Details**: Full information display
- **Add Student**: Create new student with subscription details
- **Edit Student**: Update student information
- **Suspend/Activate**: Toggle student status
- **Delete Student**: Remove student (with session cleanup)
- **Subscription Status**: Automatic expiration detection

### 5. Revenue Tracking
- **Current Month Revenue**: Automatic calculation
- **Month Selector**: View revenue for any month
- **Revenue Breakdown**: 
  - Total Revenue
  - Total Hours
  - Session Count
  - Average per Session
  - Average per Hour
- **Reactive Calculations**: Updates automatically when data changes

### 6. Profile
- User information display
- Logout functionality
- Settings placeholder

## 📦 Setup Instructions

### Prerequisites
- Flutter SDK (3.7.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd rabwa
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code (Isar entities)**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 🗄️ Database

The app uses **Isar** for local database storage:
- **Student Entity**: Stores student information
- **Session Entity**: Tracks class sessions
- **User Entity**: Manages authentication

All data is stored locally and ready for future backend integration.

## 📁 Project Structure

```
lib/
├── core/
│   ├── theme/          # App theme & colors
│   ├── widgets/         # Reusable widgets
│   ├── router/          # Navigation configuration
│   ├── utils/           # Utility functions
│   └── constants/      # App constants
│
├── domain/
│   ├── models/          # Domain models
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Business logic
│
├── data/
│   ├── models/          # Data entities (Isar)
│   ├── repositories/    # Repository implementations
│   └── datasources/     # Data sources
│
├── features/
│   ├── splash/          # Splash screen
│   ├── auth/            # Authentication
│   ├── dashboard/       # Dashboard
│   ├── students/         # Students management
│   ├── revenue/         # Revenue tracking
│   ├── profile/         # User profile
│   └── main/            # Main navigation
│
└── di/                  # Dependency injection
```

## 🔧 Key Technologies

- **Flutter**: UI framework
- **Bloc (Cubit)**: State management
- **GoRouter**: Navigation
- **GetIt**: Dependency injection
- **Isar**: Local database
- **Google Fonts**: Typography
- **Material 3**: Design system

## ✅ Production Ready Features

- ✅ Clean Architecture implementation
- ✅ SOLID principles
- ✅ Error handling
- ✅ Loading states
- ✅ Empty states
- ✅ Form validation
- ✅ Dynamic calculations (no static data)
- ✅ Reactive updates
- ✅ Scalable structure
- ✅ Code comments
- ✅ Type safety

## 🚧 Future Enhancements

- Backend API integration
- Cloud sync
- Advanced analytics
- Export reports
- Notifications
- Multi-language support

## 📝 Notes

- All calculations are dynamic and based on real stored data
- No hardcoded business values
- Ready for backend integration
- Fully scalable architecture
- Production-ready code quality

## 👨‍💻 Development

### Running Tests
```bash
flutter test
```

### Building for Release
```bash
flutter build apk --release
# or
flutter build ios --release
```

## 📄 License

This project is private and proprietary.

---

Built with ❤️ using Flutter & Clean Architecture
