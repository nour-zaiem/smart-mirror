import 'constants.dart';

class Validators {
  // Validation de l'email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.emailRequired;
    }
    
    // Regex pour validation email
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    
    if (!emailRegex.hasMatch(value)) {
      return AppConstants.emailInvalid;
    }
    
    return null;
  }
  
  // Validation du mot de passe
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.passwordRequired;
    }
    
    if (value.length < 6) {
      return AppConstants.passwordTooShort;
    }
    
    return null;
  }
  
  // Validation du nom
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.nameRequired;
    }
    
    if (value.length < 2) {
      return 'Le nom doit contenir au moins 2 caractères';
    }
    
    if (value.length > 50) {
      return 'Le nom ne doit pas dépasser 50 caractères';
    }
    
    return null;
  }
  
  // Validation du genre
  static String? validateGender(String? value) {
    if (value == null || value.isEmpty) {
      return AppConstants.genderRequired;
    }
    
    if (!AppConstants.genderMale.contains(value) && 
        !AppConstants.genderFemale.contains(value)) {
      return 'Veuillez choisir un genre valide';
    }
    
    return null;
  }
  
  // Validation du titre d'une case
  static String? validateCaseTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le titre est requis';
    }
    
    if (value.length < 2) {
      return 'Le titre doit contenir au moins 2 caractères';
    }
    
    if (value.length > 30) {
      return 'Le titre ne doit pas dépasser 30 caractères';
    }
    
    return null;
  }
  
  // Validation de la description d'une case
  static String? validateCaseDescription(String? value) {
    if (value == null || value.isEmpty) {
      return 'La description est requise';
    }
    
    if (value.length < 10) {
      return 'La description doit contenir au moins 10 caractères';
    }
    
    if (value.length > 200) {
      return 'La description ne doit pas dépasser 200 caractères';
    }
    
    return null;
  }
  
  // Validation du message de chat
  static String? validateChatMessage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le message ne peut pas être vide';
    }
    
    if (value.length > 500) {
      return 'Le message ne doit pas dépasser 500 caractères';
    }
    
    return null;
  }
  
  // Validation du montant (budget)
  static String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le montant est requis';
    }
    
    final amount = double.tryParse(value);
    if (amount == null) {
      return 'Veuillez entrer un montant valide';
    }
    
    if (amount < 0) {
      return 'Le montant ne peut pas être négatif';
    }
    
    if (amount > 999999) {
      return 'Le montant est trop élevé';
    }
    
    return null;
  }
  
  // Validation de la quantité (stock)
  static String? validateQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return 'La quantité est requise';
    }
    
    final quantity = int.tryParse(value);
    if (quantity == null) {
      return 'Veuillez entrer une quantité valide';
    }
    
    if (quantity < 0) {
      return 'La quantité ne peut pas être négative';
    }
    
    if (quantity > 9999) {
      return 'La quantité est trop élevée';
    }
    
    return null;
  }
  
  // Validation du numéro de téléphone
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le numéro de téléphone est requis';
    }
    
    // Regex pour validation téléphone (français)
    final phoneRegex = RegExp(
      r'^(?:(?:\+|00)33|0)\s*[1-9](?:[\s.-]*\d{2}){4}$',
    );
    
    if (!phoneRegex.hasMatch(value.replaceAll(' ', ''))) {
      return 'Veuillez entrer un numéro de téléphone valide';
    }
    
    return null;
  }
  
  // Validation du code postal
  static String? validatePostalCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Le code postal est requis';
    }
    
    // Regex pour validation code postal (français)
    final postalCodeRegex = RegExp(r'^\d{5}$');
    
    if (!postalCodeRegex.hasMatch(value)) {
      return 'Veuillez entrer un code postal valide (5 chiffres)';
    }
    
    return null;
  }
  
  // Validation personnalisée avec regex
  static String? validateCustom(String? value, String regex, String errorMessage) {
    if (value == null || value.isEmpty) {
      return 'Ce champ est requis';
    }
    
    final customRegex = RegExp(regex);
    if (!customRegex.hasMatch(value)) {
      return errorMessage;
    }
    
    return null;
  }
  
  // Validation de longueur minimale et maximale
  static String? validateLength(String? value, int minLength, int maxLength, {String? fieldName}) {
    final field = fieldName ?? 'Ce champ';
    
    if (value == null || value.isEmpty) {
      return '$field est requis';
    }
    
    if (value.length < minLength) {
      return '$field doit contenir au moins $minLength caractères';
    }
    
    if (value.length > maxLength) {
      return '$field ne doit pas dépasser $maxLength caractères';
    }
    
    return null;
  }
  
  // Validation multiple (combine plusieurs validations)
  static String? validateMultiple(String? value, List<String? Function(String?)> validators) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) {
        return result;
      }
    }
    return null;
  }
}
