# Blog App - AI Coding Instructions

## Architecture Overview

This is a **multi-platform Flutter blog application** with a Provider-based state management pattern. It fetches blog posts from JSONPlaceholder API with local SQLite caching, user authentication, and favorites management.

### Core Layers

1. **Data Layer** (`lib/core/`)
   - **Services** (`service/`) - API calls via Dio with offline fallback
     - `PostService`: Fetches posts from `/posts` endpoint, caches to SQLite
     - `AuthService`/`UserService`: User authentication and profile
   - **Storage** (`storage/sql_lite_service.dart`) - SQLite database with Singleton pattern (`DatabaseHelper.instance`)
   - **Models** (`model/`) - Data classes with `fromJson`/`toJson` factories and `copyWith` patterns
   - **Config** (`config/dio_config.dart`) - Centralized Dio HTTP client with interceptors

2. **State Management** (`lib/core/provider/`)
   - Provider pattern with `ChangeNotifier` (not Riverpod)
   - **Providers**: `AuthProvider`, `PostProvider`, `UserProvider`, `ScreenProvider`
   - Initialized in `main.dart` via `MultiProvider`
   - Key pattern: Load data once (`_loaded` flag), notify listeners on mutations

3. **Presentation Layer** (`lib/module/`)
   - Feature-based structure: `home`, `homeScreen`, `postDetailScreen`, `profileScreen`, `authScreens`, `favorite`, `setting`
   - Each module is self-contained with screens/widgets
   - Navigation via route names in `utils/string/route_name.dart`

4. **Utilities** (`lib/utils/`)
   - `theme/` - Material Design theming
   - `widget/` - Reusable custom widgets
   - `extention/` - Dart extension methods
   - `string/` - Constants (route names, strings)

## Critical Development Patterns

### State Management with Provider

```dart
// Always use ChangeNotifier in providers
class PostProvider extends ChangeNotifier {
  List<PostModel> _posts = [];
  List<PostModel> get posts => _posts;  // Private with public getter
  
  // Load data once pattern
  bool _loaded = false;
  Future<void> loadPosts() async {
    if (_loaded) return;  // Prevent duplicate calls
    isLoading = true;
    notifyListeners();
    _posts = await _service.getAllPost();
    _loaded = true;
    isLoading = false;
    notifyListeners();
  }
}
```

**Usage in widgets:**
- `Consumer<Provider>` for reactive widgets
- `context.read<Provider>()` in callbacks (not during build)
- `context.watch<Provider>()` in build method (auto-rebuilds)

### API & Offline-First Strategy

Posts flow: **API** → **SQLite cache** → **Provider** → **UI**

```dart
// PostService.getAllPost():
// 1. Try API call to /posts
// 2. On success: clear DB, insert new posts, return from API
// 3. On error: return cached data from SQLite (offline mode)
```

Services handle networking, database serves as fallback. Services should NOT be singletons - instantiated per provider.

### Model Patterns

```dart
// All models must implement:
factory Model.fromJson(Map<String, dynamic> json) => Model(...);
Map<String, dynamic> toJson() => {...};
Model copyWith({...}) => Model(...);  // For immutability in updates
```

### Routing

- No GoRouter - uses manual `Navigator` with route names
- Route names: `RouteName.home`, `RouteName.postDetails`, etc.
- Pass arguments: `MaterialPageRoute(builder: ..., arguments: postModel)`
- Retrieve: `settings.arguments as PostModel` in router

### Database (SQLite)

- Singleton: `DatabaseHelper.instance.database`
- Tables: `Favorites`, `Posts`, `Users` (see `_onCreate` for schema)
- Cross-platform: `sqflite_common_ffi` for desktop (Windows/Linux/macOS)
- Always use `DatabaseHelper.getFavoriteIds()` before modifying favorites

## Project-Specific Conventions

1. **Naming**: CamelCase for classes, snake_case for methods, `_private` for internal state
2. **Constants**: All routes in `route_name.dart`, theme in `utils/theme/`
3. **Widget Builders**: Inline widgets in screens, extract only reusable components to `utils/widget/`
4. **Validation**: Static methods in providers (e.g., `AuthProvider.validateEmail()`)
5. **Error Handling**: Services catch exceptions, log with `print()`, return fallback data from DB
6. **Loading States**: Use `isLoading` boolean in providers, update UI with conditional rendering

## Build & Run Commands

```bash
# Get dependencies
flutter pub get

# Run on Windows/Linux (with SQLite FFI support initialized in main.dart)
flutter run -d windows
flutter run -d linux

# Run on Android/iOS
flutter run -d android
flutter run -d ios

# Run web
flutter run -d chrome
```

## Important File Locations

- **Entry Point**: [lib/main.dart](lib/main.dart) - Provider setup, database init
- **Route Configuration**: [lib/core/router/router_app.dart](lib/core/router/router_app.dart)
- **API Configuration**: [lib/core/config/dio_config.dart](lib/core/config/dio_config.dart)
- **Database Schema**: [lib/core/storage/sql_lite_service.dart](lib/core/storage/sql_lite_service.dart)
- **Models**: [lib/core/model/](lib/core/model/)
- **Features**: [lib/module/](lib/module/)

## Common Tasks

**Add a new feature:**
1. Create model in `lib/core/model/`
2. Create service in `lib/core/service/`
3. Create provider in `lib/core/provider/`
4. Create UI in new folder under `lib/module/`
5. Add route to `RouterApp` and `RouteName`

**Add database table:**
1. Update `_onCreate()` in `sql_lite_service.dart`
2. Add CRUD methods to `DatabaseHelper`
3. Reference in relevant service

**Debug offline mode:**
Toggle exception in service's API call or disconnect network to test fallback to SQLite cache.
