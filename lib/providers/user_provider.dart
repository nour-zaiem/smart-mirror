import 'package:flutter/material.dart';

class UserProvider extends ChangeNotifier {
  bool _isFemale = true;
  String _firstName = '';
  String _lastName = '';
  int _age = 0;
  String _place = '';
  bool _isVeiled = false;

  // Données de cuisine par utilisateur
  Map<String, Map<String, dynamic>> _userCuisineData = {};

  bool get isFemale => _isFemale;
  String get firstName => _firstName;
  String get lastName => _lastName;
  int get age => _age;
  String get place => _place;
  bool get isVeiled => _isVeiled;

  void setGender(bool female) {
    _isFemale = female;
    notifyListeners();
  }

  void setUserInfo({
    required String firstName,
    required String lastName,
    required int age,
    required String place,
    bool isVeiled = false,
  }) {
    _firstName = firstName;
    _lastName = lastName;
    _age = age;
    _place = place;
    _isVeiled = isVeiled;
    notifyListeners();
  }

  // Méthodes pour gérer les données de cuisine par utilisateur
  String get _userKey => '${_firstName}_${_lastName}_${_age}';

  List<Map<String, dynamic>> getFridgeItems() {
    return _userCuisineData[_userKey]?['fridgeItems'] as List<Map<String, dynamic>>? ?? _getDefaultFridgeItems();
  }

  List<Map<String, dynamic>> getFreezerItems() {
    return _userCuisineData[_userKey]?['freezerItems'] as List<Map<String, dynamic>>? ?? _getDefaultFreezerItems();
  }

  List<Map<String, dynamic>> getRandoItems() {
    return _userCuisineData[_userKey]?['randoItems'] as List<Map<String, dynamic>>? ?? _getDefaultRandoItems();
  }

  void updateFridgeItems(List<Map<String, dynamic>> items) {
    if (!_userCuisineData.containsKey(_userKey)) {
      _userCuisineData[_userKey] = {
        'fridgeItems': _getDefaultFridgeItems(),
        'freezerItems': _getDefaultFreezerItems(),
        'randoItems': _getDefaultRandoItems(),
      };
    }
    _userCuisineData[_userKey]!['fridgeItems'] = items;
    notifyListeners();
  }

  void updateFreezerItems(List<Map<String, dynamic>> items) {
    if (!_userCuisineData.containsKey(_userKey)) {
      _userCuisineData[_userKey] = {
        'fridgeItems': _getDefaultFridgeItems(),
        'freezerItems': _getDefaultFreezerItems(),
        'randoItems': _getDefaultRandoItems(),
      };
    }
    _userCuisineData[_userKey]!['freezerItems'] = items;
    notifyListeners();
  }

  void updateRandoItems(List<Map<String, dynamic>> items) {
    if (!_userCuisineData.containsKey(_userKey)) {
      _userCuisineData[_userKey] = {
        'fridgeItems': _getDefaultFridgeItems(),
        'freezerItems': _getDefaultFreezerItems(),
        'randoItems': _getDefaultRandoItems(),
      };
    }
    _userCuisineData[_userKey]!['randoItems'] = items;
    notifyListeners();
  }

  // Données par défaut pour un nouvel utilisateur
  List<Map<String, dynamic>> _getDefaultFridgeItems() {
    return [
      {'icon': 'tomate.png', 'name': 'Tomates', 'date': '25/01/2026', 'quantity': 'x3'},
      {'icon': 'lasagne.png', 'name': 'Ravioli', 'date': '30/01/2026', 'quantity': 'x1'},
      {'icon': 'viande.png', 'name': 'Jambon', 'date': '24/01/2026', 'quantity': '250.00 g'},
      {'icon': 'fraise.png', 'name': 'Framboise', 'date': '28/01/2026', 'quantity': '0.75 kg'},
      {'icon': 'jus.png', 'name': 'Jus d\'orange', 'date': '15/02/2026', 'quantity': '40%'},
    ];
  }

  List<Map<String, dynamic>> _getDefaultFreezerItems() {
    return [
      {'icon': 'pain.png', 'name': 'Baguette', 'date': '20/02/2026', 'quantity': 'x4'},
      {'icon': 'thon.png', 'name': 'Saumon', 'date': '10/03/2026', 'quantity': '0.60 kg'},
    ];
  }

  List<Map<String, dynamic>> _getDefaultRandoItems() {
    return [
      {'icon': 'pharma.png', 'name': 'Pansement', 'date': null, 'quantity': 'x4'},
      {'icon': 'eau.png', 'name': 'Bouteille d\'eau', 'date': null, 'quantity': '1.50 l'},
    ];
  }
}
