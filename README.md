# Flutter Authentication & Product Showcase

A modern Flutter application demonstrating authentication flows, state management with Riverpod, and API integration. Features a clean Material Design 3 UI with responsive layouts for mobile and web.

## ✨ Features

- **🔐 Complete Authentication System**
  - User registration with validation
  - Login with email and password
  - Session persistence using SharedPreferences
  - Automatic route guarding and redirects

- **🛍️ Product Catalog**
  - Fetches real-time data from FakeStore API
  - Responsive grid/list layouts
  - Product images with error handling
  - Smooth scrolling through all products

- **🎨 Modern UI/UX**
  - Material Design 3 theming
  - Responsive design (mobile & web)
  - Loading states and error handling
  - Clean, intuitive navigation

- **⚡ State Management**
  - Riverpod for reactive state
  - Centralized authentication state
  - Persistent user sessions

## 📸 Screenshots

<!-- Add your screenshots here -->
```
[Login Screen]  [Register Screen]  [Profile & Products]
```

## 🏗️ Architecture

```
lib/
├── main.dart                    # App entry point & routing
└── features/
    └── auth/
        ├── models/
        │   └── user.dart        # User data model
        ├── screens/
        │   ├── login_screen.dart
        │   ├── register_screen.dart
        │   └── profile_screen.dart
        ├── services/
        │   ├── auth_service.dart      # Authentication logic
        │   └── product_service.dart   # API integration
        └── state/
            └── auth_provider.dart     # Riverpod state management
```

### Design Patterns

- **Feature-First Structure**: Organized by features for scalability
- **Service Layer**: Separation of business logic from UI
- **State Management**: Riverpod StateNotifier pattern
- **Repository Pattern**: Services abstract data sources

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (>=3.9.2)
- Dart SDK (>=3.9.2)
- An IDE (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/YOUR_USERNAME/flutter-auth-product-showcase.git
   cd flutter-auth-product-showcase
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

### Running Tests

```bash
flutter test
```

## 📦 Dependencies

| Package | Purpose |
|---------|---------|
| [flutter_riverpod](https://pub.dev/packages/flutter_riverpod) | State management |
| [go_router](https://pub.dev/packages/go_router) | Declarative routing |
| [shared_preferences](https://pub.dev/packages/shared_preferences) | Local data persistence |
| [http](https://pub.dev/packages/http) | API requests |

## 🔑 Key Implementations

### Authentication Flow

```dart
// Login with automatic session persistence
await ref.read(authProvider.notifier).login(email, password);

// Registration
await ref.read(authProvider.notifier).register(name, email, password);

// Logout
await ref.read(authProvider.notifier).logout();
```

### Route Protection

The app uses GoRouter with automatic redirects:
- Unauthenticated users → Login screen
- Authenticated users trying to access auth screens → Profile screen

### API Integration

Fetches products from [FakeStore API](https://fakestoreapi.com/):
```dart
final products = await ProductService().fetchProducts();
```

## 🧪 Testing

The project includes widget tests for:
- Initial app state (login screen display)
- Registration flow (form submission → profile navigation)
- Session persistence

Run tests with coverage:
```bash
flutter test --coverage
```

## 📱 Responsive Design

- **Mobile**: Single column list view
- **Tablet/Desktop (≥900px)**: 3-column grid layout
- **Form layouts**: Centered with max-width constraints

## 🛠️ Development

### Code Quality

- **Linting**: Uses `flutter_lints` with custom rules
- **Analysis**: Run `flutter analyze` for static analysis
- **Formatting**: Run `dart format .` to format code

### Custom Lint Rules

```yaml
- directives_ordering: true
- avoid_print: true
- always_declare_return_types: true
- prefer_const_constructors: true
- prefer_final_locals: true
```

## 🔮 Future Enhancements

- [ ] Add password visibility toggle
- [ ] Implement "Remember Me" functionality
- [ ] Add password reset flow
- [ ] Integrate real backend API
- [ ] Add product search and filtering
- [ ] Implement shopping cart
- [ ] Add dark mode support
- [ ] Biometric authentication
- [ ] Offline mode with local caching

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**Akshay Vijayan**
- GitHub: [@akshayvijayan](https://github.com/akshayvijayan)
- LinkedIn: [Akshay Vijayan](https://linkedin.com/in/akshay-vijayan)

## 🙏 Acknowledgments

- [FakeStore API](https://fakestoreapi.com/) for product data
- Flutter team for the amazing framework
- Riverpod community for state management patterns

---

**⭐ If you found this project helpful, please give it a star!**
