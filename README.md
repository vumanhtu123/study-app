Project study app

lib/
│
├── main.dart
├── app/                        # Entry point, theme, routes, di
│   ├── di/                     # Dependency Injection (get_it, injectable)
│   │   ├── di.dart
│   │   └── di.config.dart
│   ├── router/                 # AppRouter, route config
│   └── theme/                  # Colors, TextStyles
│
├── core/                       # Tầng core dùng chung
│   ├── bloc/                   # Base Cubit, Base State
│   │   ├── base_cubit.dart
│   │   └── base_state.dart
│   ├── constants/              # App constants (keys, API base url, etc.)
│   ├── utils/                  # Helpers, formatters, validators
│   ├── error/                  # Exception, Failure, Error Handler
│   └── network/                # API client, Dio config, Interceptors
│
├── data/                       # Tầng Data
│   ├── models/                 # Model mapping (JSON → Dart object)
│   │   └── user_model.dart
│   ├── repositories/           # Repository: triển khai gọi API / local
│   │   └── auth_repository.dart
│   └── datasources/            # Source: remote (API), local (Hive, SQLite)
│       ├── auth_remote.dart
│       └── auth_local.dart
│
├── domain/                     # Tầng Domain (optional, nếu muốn clean)
│   ├── entities/               # Entities: business object
│   └── usecases/               # Business logic (login, logout, etc.)
│
└── presentation/               # Tầng UI
├── features/
│   ├── auth/               # Mỗi feature một folder
│   │   ├── cubit/
│   │   │   ├── auth_cubit.dart
│   │   │   └── auth_state.dart
│   │   ├── pages/
│   │   │   └── login_page.dart
│   │   └── widgets/
│   │       └── login_form.dart
│   ├── home/
│   │   ├── cubit/
│   │   └── pages/
│   └── ...
├── common/                 # Widget dùng chung: Button, Input, Loader
└── app_cubit/              # Cubit quản lý state toàn app (auth, theme)

flutter pub run build_runner build --delete-conflicting-outputs

Singleton: chỉ tạo một instance duy nhất và dùng lại cho mọi nơi.

Factory: luôn tạo instance mới mỗi lần bạn yêu cầu.

Design Pattern Dependency Injection: Là cách đưa phụ thuộc (dependency) từ ngoài vào class, thay vì class đó tự tạo.

DI chỉ là cơ chế quản lý và cung cấp đối tượng.
