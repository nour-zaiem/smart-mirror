import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'Smart Mirror';
  static const String appVersion = '1.0.0';
  
  // API
  static const String apiBaseUrl = 'http://localhost:3000/api';
  static const Duration apiTimeout = Duration(seconds: 30);
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'theme_preference';
  static const String languageKey = 'language_preference';
  
  // Gender
  static const String genderMale = 'Homme';
  static const String genderFemale = 'Femme';
  
  // Case Categories
  static const List<String> caseCategories = [
    'kitchen',
    'budget', 
    'bedroom',
    'bathroom',
    'living_room',
    'office',
    'garage',
    'garden',
  ];
  
  // Default Cases
  static const List<Map<String, dynamic>> defaultCases = [
    {
      'title': 'Cuisine',
      'description': 'Gérez vos achats et stocks alimentaires',
      'icon': 'kitchen',
      'category': 'kitchen',
      'color': 0xFFFF6B6B,
    },
    {
      'title': 'Budget',
      'description': 'Suivez vos dépenses et revenus',
      'icon': 'account_balance_wallet',
      'category': 'budget',
      'color': 0xFF4ECDC4,
    },
    {
      'title': 'Chambre',
      'description': 'Organisez votre espace personnel',
      'icon': 'bed',
      'category': 'bedroom',
      'color': 0xFF45B7D1,
    },
    {
      'title': 'Salle de bain',
      'description': 'Gérez vos produits de toilette',
      'icon': 'bathtub',
      'category': 'bathroom',
      'color': 0xFF96CEB4,
    },
    {
      'title': 'Salon',
      'description': 'Espace de vie familial',
      'icon': 'weekend',
      'category': 'living_room',
      'color': 0xFFFECA57,
    },
    {
      'title': 'Bureau',
      'description': 'Espace de travail et études',
      'icon': 'work',
      'category': 'office',
      'color': 0xFF9C88FF,
    },
  ];
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 1000);
  
  // Text Styles
  static const TextStyle headline1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    letterSpacing: -1.5,
  );
  
  static const TextStyle headline2 = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    letterSpacing: -0.5,
  );
  
  static const TextStyle headline3 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
  );
  
  static const TextStyle bodyText1 = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.5,
  );
  
  static const TextStyle bodyText2 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.25,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.4,
  );
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingSM = 8.0;
  static const double spacingMD = 16.0;
  static const double spacingLG = 24.0;
  static const double spacingXL = 32.0;
  static const double spacingXXL = 48.0;
  
  // Border Radius
  static const double radiusSM = 4.0;
  static const double radiusMD = 8.0;
  static const double radiusLG = 16.0;
  static const double radiusXL = 24.0;
  static const double radiusXXL = 32.0;
  
  // Screen Breakpoints
  static const double mobileBreakpoint = 600.0;
  static const double tabletBreakpoint = 1024.0;
  static const double desktopBreakpoint = 1440.0;
  
  // Error Messages
  static const String networkError = 'Erreur de connexion. Vérifiez votre internet.';
  static const String serverError = 'Erreur serveur. Réessayez plus tard.';
  static const String authError = 'Erreur d\'authentification.';
  static const String unknownError = 'Une erreur inconnue est survenue.';
  
  // Success Messages
  static const String saveSuccess = 'Données sauvegardées avec succès!';
  static const String deleteSuccess = 'Élément supprimé avec succès!';
  static const String updateSuccess = 'Mise à jour réussie!';
  
  // Validation Messages
  static const String emailRequired = 'L\'email est requis';
  static const String emailInvalid = 'L\'email n\'est pas valide';
  static const String passwordRequired = 'Le mot de passe est requis';
  static const String passwordTooShort = 'Le mot de passe doit contenir au moins 6 caractères';
  static const String nameRequired = 'Le nom est requis';
  static const String genderRequired = 'Le genre est requis';
}

class AppColors {
  // Gender-based colors
  static const Color malePrimary = Color(0xFF2196F3);
  static const Color maleSecondary = Color(0xFF1976D2);
  static const Color maleAccent = Color(0xFF64B5F6);
  
  static const Color femalePrimary = Color(0xFFE91E63);
  static const Color femaleSecondary = Color(0xFFC2185B);
  static const Color femaleAccent = Color(0xFFF48FB1);
  
  // Common colors
  static const Color primary = Color(0xFF2196F3);
  static const Color secondary = Color(0xFFE91E63);
  static const Color accent = Color(0xFFFF9800);
  
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  static const Color background = Color(0xFFFAFAFA);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF212121);
  static const Color onBackground = Color(0xFF757575);
}
