// auth_repository.dart
import 'package:injectable/injectable.dart';
import '../models/models.dart';

abstract class AuthRepository {
  Future<User> login(String email, String password);
  Future<void> logout();
}

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  @override
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 3));
    return User(id: "1", name: "Tú");
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
