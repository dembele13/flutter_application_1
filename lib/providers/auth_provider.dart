import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  bool _isAuthenticated = false;
  Map<String, dynamic>? _user;
  String? _errorMessage;

  // Getters
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated;
  Map<String, dynamic>? get user => _user;
  String? get errorMessage => _errorMessage;

  // ====================== VÉRIFIER L'ÉTAT D'AUTHENTIFICATION AU DÉMARRAGE ======================
  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await _authService.getToken();
      _isAuthenticated = token != null && token.isNotEmpty;

      if (_isAuthenticated) {
        // Tu peux ici appeler une route /user pour récupérer les infos fraîches si tu veux
        // Pour l'instant on garde simple
      }
    } catch (e) {
      _isAuthenticated = false;
      _errorMessage = "Erreur lors de la vérification de l'authentification";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ====================== INSCRIPTION ======================
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      _isAuthenticated = true;
      _user = result['user'];
      _errorMessage = null;
    } catch (e) {
      _isAuthenticated = false;
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // ====================== CONNEXION ======================
  Future<void> login(String email, String password) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _authService.login(
        email: email,
        password: password,
      );

      _isAuthenticated = true;
      _user = result['user'];
      _errorMessage = null;
    } catch (e) {
      _isAuthenticated = false;
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  // ====================== DÉCONNEXION ======================
  Future<void> logout() async {
    _setLoading(true);

    try {
      await _authService.logout();
    } catch (e) {
      // On continue même si le serveur répond mal
      debugPrint("Erreur lors du logout serveur : $e");
    } finally {
      _isAuthenticated = false;
      _user = null;
      _errorMessage = null;
      _setLoading(false);
    }
  }

  // ====================== MÉTHODES INTERNES ======================
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // Optionnel : rafraîchir les infos utilisateur
  Future<void> refreshUser() async {
    // Tu peux l'implémenter plus tard avec apiService.get('user')
  }
}