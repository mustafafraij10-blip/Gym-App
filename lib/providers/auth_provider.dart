import 'package:flutter/material.dart';
import 'package:gym_access/models/user_model.dart';
import 'package:gym_access/services/database_service.dart';
import 'package:gym_access/services/session_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isLoading => _isLoading;

  Future<void> checkSession() async {
    _isLoading = true;
    notifyListeners();
    final userId = await SessionService.instance.getLoggedInUserId();
    if (userId != null) {
      _currentUser = await DatabaseService.instance.getUserById(userId);
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<String?> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final existing = await DatabaseService.instance.getUserByEmail(email.trim());
    if (existing != null) return 'This email is already registered.';

    final id = await DatabaseService.instance.createUser(
      UserModel(
        fullName: fullName.trim(),
        email: email.trim(),
        password: password,
      ),
    );
    _currentUser = UserModel(id: id, fullName: fullName.trim(), email: email.trim(), password: password);
    await SessionService.instance.saveLoggedInUser(id);
    notifyListeners();
    return null;
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    final user = await DatabaseService.instance.login(email.trim(), password);
    if (user == null) return 'Invalid email or password.';
    _currentUser = user;
    await SessionService.instance.saveLoggedInUser(user.id!);
    notifyListeners();
    return null;
  }

  Future<void> logout() async {
    _currentUser = null;
    await SessionService.instance.clearSession();
    notifyListeners();
  }
}
