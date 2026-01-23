import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _usersKey = 'app_users';
  static const String _currentUserKey = 'current_user';
  static User? _currentUser;

  // Getters
  static User? get currentUser => _currentUser;
  static bool get isAuthenticated => _currentUser != null;

  // Initialiser l'authentification au démarrage
  static Future<void> init() async {
    await _loadCurrentUser();
  }

  // Charger l'utilisateur courant depuis le stockage local
  static Future<void> _loadCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_currentUserKey);
      if (userJson != null) {
        _currentUser = User.fromJson(json.decode(userJson));
      }
    } catch (e) {
      print('Error loading current user: $e');
    }
  }

  // Sauvegarder l'utilisateur courant
  static Future<void> _saveCurrentUser(User user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_currentUserKey, json.encode(user.toJson()));
      _currentUser = user;
    } catch (e) {
      print('Error saving current user: $e');
    }
  }

  // Charger tous les utilisateurs
  static Future<List<User>> _loadUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString(_usersKey);
      if (usersJson != null) {
        final List<dynamic> usersList = json.decode(usersJson);
        return usersList.map((user) => User.fromJson(user)).toList();
      }
    } catch (e) {
      print('Error loading users: $e');
    }
    return [];
  }

  // Sauvegarder tous les utilisateurs
  static Future<void> _saveUsers(List<User> users) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_usersKey, json.encode(users.map((u) => u.toJson()).toList()));
    } catch (e) {
      print('Error saving users: $e');
    }
  }

  // Inscription
  static Future<User> register(String firstName, String lastName, String email, String gender, String password) async {
    try {
      final users = await _loadUsers();
      
      // Vérifier si l'email existe déjà
      if (users.any((user) => user.email == email)) {
        throw Exception('Cet email est déjà utilisé');
      }

      // Créer le nouvel utilisateur
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        firstName: firstName,
        lastName: lastName,
        email: email,
        gender: gender,
        password: password, // En production, il faudrait hasher le mot de passe
        age: 0,
        place: '',
        isVeiled: gender == 'female' ? false : null,
        createdAt: DateTime.now(),
      );

      // Ajouter à la liste des utilisateurs
      users.add(newUser);
      await _saveUsers(users);
      
      // Connecter automatiquement l'utilisateur
      await _saveCurrentUser(newUser);
      
      return newUser;
    } catch (e) {
      throw Exception('Erreur d\'inscription: $e');
    }
  }

  // Connexion
  static Future<User> login(String email, String password) async {
    try {
      final users = await _loadUsers();
      
      // Rechercher l'utilisateur
      final user = users.firstWhere(
        (user) => user.email == email && user.password == password,
        orElse: () => throw Exception('Email ou mot de passe incorrect'),
      );

      // Sauvegarder l'utilisateur courant
      await _saveCurrentUser(user);
      
      return user;
    } catch (e) {
      throw Exception('Erreur de connexion: $e');
    }
  }

  // Déconnexion
  static Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_currentUserKey);
      _currentUser = null;
    } catch (e) {
      print('Error during logout: $e');
    }
  }

  // Mettre à jour le profil utilisateur
  static Future<User> updateProfile(Map<String, dynamic> updates) async {
    try {
      if (_currentUser == null) {
        throw Exception('Aucun utilisateur connecté');
      }

      final users = await _loadUsers();
      final userIndex = users.indexWhere((user) => user.id == _currentUser!.id);
      
      if (userIndex == -1) {
        throw Exception('Utilisateur non trouvé');
      }

      // Mettre à jour l'utilisateur
      final updatedUser = User(
        id: _currentUser!.id,
        firstName: updates['firstName'] ?? _currentUser!.firstName,
        lastName: updates['lastName'] ?? _currentUser!.lastName,
        email: updates['email'] ?? _currentUser!.email,
        gender: updates['gender'] ?? _currentUser!.gender,
        password: updates['password'] ?? _currentUser!.password,
        age: updates['age'] ?? _currentUser!.age,
        place: updates['place'] ?? _currentUser!.place,
        isVeiled: updates['isVeiled'] ?? _currentUser!.isVeiled,
        createdAt: _currentUser!.createdAt,
      );

      users[userIndex] = updatedUser;
      await _saveUsers(users);
      await _saveCurrentUser(updatedUser);
      
      return updatedUser;
    } catch (e) {
      throw Exception('Erreur de mise à jour: $e');
    }
  }

  // Vérifier si l'email existe déjà
  static Future<bool> checkEmailExists(String email) async {
    try {
      final users = await _loadUsers();
      return users.any((user) => user.email == email);
    } catch (e) {
      return false;
    }
  }

  // Réinitialiser le mot de passe
  static Future<void> resetPassword(String email) async {
    try {
      final users = await _loadUsers();
      final userIndex = users.indexWhere((user) => user.email == email);
      
      if (userIndex == -1) {
        throw Exception('Email non trouvé');
      }

      // En production, enverrait un email avec un nouveau mot de passe
      // Pour la démo, on réinitialise avec un mot de passe par défaut
      users[userIndex] = users[userIndex].copyWith(password: '123456');
      await _saveUsers(users);
      
    } catch (e) {
      throw Exception('Erreur de réinitialisation: $e');
    }
  }

  // Supprimer le compte utilisateur
  static Future<void> deleteAccount() async {
    try {
      if (_currentUser == null) {
        throw Exception('Aucun utilisateur connecté');
      }

      final users = await _loadUsers();
      users.removeWhere((user) => user.id == _currentUser!.id);
      await _saveUsers(users);
      await logout();
      
    } catch (e) {
      throw Exception('Erreur de suppression: $e');
    }
  }
}
