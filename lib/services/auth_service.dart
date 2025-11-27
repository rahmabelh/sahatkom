// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Vérifier si l'utilisateur est connecté
  Future<bool> isUserLoggedIn() async {
    return _auth.currentUser != null;
  }

  // Vérifier si l'utilisateur a un compte client complet
  Future<bool> hasClientAccount() async {
    final user = _auth.currentUser;
    if (user == null) return false;
    
    // Vérifier dans les préférences ou Firestore si le profil client est complet
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('client_profile_complete') ?? false;
  }

  // Sauvegarder l'état du profil client
  Future<void> setClientProfileComplete(bool complete) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('client_profile_complete', complete);
  }
}