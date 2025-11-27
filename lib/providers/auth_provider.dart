// lib/providers/auth_provider.dart
import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  
  bool _isLoggedIn = false;
  bool _hasClientAccount = false;

  bool get isLoggedIn => _isLoggedIn;
  bool get hasClientAccount => _hasClientAccount;

  Future<void> checkAuthStatus() async {
    _isLoggedIn = await _authService.isUserLoggedIn();
    _hasClientAccount = await _authService.hasClientAccount();
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    // Implémentez la logique de connexion Firebase
    // Après connexion réussie :
    await _authService.setClientProfileComplete(true);
    await checkAuthStatus();
  }

  Future<void> logout() async {
    // Implémentez la logique de déconnexion
    await _authService.setClientProfileComplete(false);
    await checkAuthStatus();
  }
}