import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';
import '../utils/uuid_generator.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  static const String _userKey = 'current_user';

  User? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isLoading => _isLoading;
  bool get isAdmin => _user?.isAdmin ?? false;

  Future<void> loadUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userData = prefs.getString(_userKey);
      if (userData != null) {
        _user = User.fromJson(json.decode(userData));
        notifyListeners();
      }
    } catch (e) {
      debugPrint('Error loading user: $e');
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Mock authentication - in real app, validate with backend
      if (email.isNotEmpty && password.isNotEmpty) {
        _user = User(
          id: UuidGenerator.generate(),
          email: email,
          name: email.split('@')[0].replaceAll('.', ' ').toUpperCase(),
          isAdmin: email == 'admin@shop.com',
        );

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_userKey, json.encode(_user!.toJson()));

        _isLoading = false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      debugPrint('Login error: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _user = User(
        id: UuidGenerator.generate(),
        email: email,
        name: name,
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userKey, json.encode(_user!.toJson()));

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Registration error: $e');
    }

    _isLoading = false;
    notifyListeners();
    return false;
  }

  Future<void> logout() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    notifyListeners();
  }

  Future<void> updateProfile(User updatedUser) async {
    _user = updatedUser;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, json.encode(_user!.toJson()));
    notifyListeners();
  }
}