# Smart Store App - Flutter Project

This is a professional, production-ready Flutter e-commerce application.

## ✨ Features
- **Modern UI/UX**: Designed with Material 3 principles, including animations and custom themes.
- **Real-time API**: Fetches products and categories from `dummyjson.com`.
- **State Management**: Uses the `Provider` pattern for clean architecture.
- **Local Persistence**: Saves favorite items locally using `SQLite` via `sqflite`.
- **Theming**: Full support for Light and Dark modes.
- **Interactive UI**: Search, filter, sorting, animations (Hero transitions).

## 📁 Project Structure
- `lib/main.dart`: Entry point.
- `lib/models/`: Data models (Product).
- `lib/providers/`: State management.
- `lib/services/`: API integration.
- `lib/database/`: SQLite helper.
- `lib/screens/`: App screens (Home, List, Details, Favorites).
- `lib/widgets/`: Reusable components.

## 🚀 How to Run
1. Ensure you have the Flutter SDK installed.
2. Run `flutter pub get` to install dependencies.
3. Connect an emulator or physical device.
4. Run `flutter run`.

## 🛠 Dependencies
- `provider`: State management.
- `http`: API requests.
- `sqflite` & `path`: Local database.
- `cached_network_image`: Optimized image loading.
- `google_fonts`: Beautiful typography.

---
*Created by Google AI Studio - Professional Flutter Development*
