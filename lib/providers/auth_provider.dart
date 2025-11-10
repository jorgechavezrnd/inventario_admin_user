import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/auth_response.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  UserInfo? _currentUser;
  String? _accessToken;
  bool _isLoading = false;
  String? _error;

  UserInfo? get currentUser => _currentUser;
  String? get accessToken => _accessToken;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null && _accessToken != null;

  // Initialize - Check if user is already logged in
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await _storageService.getAccessToken();
      final userInfoJson = await _storageService.getUserInfo();

      if (token != null && userInfoJson != null) {
        _accessToken = token;
        _currentUser = UserInfo.fromJson(jsonDecode(userInfoJson));
      }
    } catch (e) {
      _error = 'Error al inicializar sesión';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Login
  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.login(username, password);

      if (response.success &&
          response.tokens != null &&
          response.user != null) {
        _accessToken = response.tokens!.accessToken;
        _currentUser = response.user;

        // Save to secure storage
        await _storageService.saveAccessToken(response.tokens!.accessToken);
        await _storageService.saveRefreshToken(response.tokens!.refreshToken);
        await _storageService.saveUserInfo(jsonEncode(response.user!.toJson()));

        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response.message;
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _storageService.clearAll();
      _currentUser = null;
      _accessToken = null;
      _error = null;
    } catch (e) {
      _error = 'Error al cerrar sesión';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Handle token expiration
  void handleTokenExpiration() {
    _currentUser = null;
    _accessToken = null;
    _error = 'Sesión expirada. Por favor inicia sesión nuevamente.';
    _storageService.clearAll();
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
