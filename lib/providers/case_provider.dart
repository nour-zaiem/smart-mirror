import 'package:flutter/foundation.dart';
import '../models/case_item.dart';
import '../services/api_service.dart';

class CaseProvider with ChangeNotifier {
  List<CaseItem> _cases = [];
  CaseItem? _selectedCase;
  bool _isLoading = false;
  String? _error;
  
  // Getters
  List<CaseItem> get cases => _cases;
  CaseItem? get selectedCase => _selectedCase;
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  // Obtenir les cases par catégorie
  List<CaseItem> getCasesByCategory(String category) {
    return _cases.where((caseItem) => caseItem.category == category).toList();
  }
  
  // Obtenir les cases actives
  List<CaseItem> get activeCases {
    return _cases.where((caseItem) => caseItem.isActive).toList();
  }
  
  // Obtenir les cases favorites (sera utilisé avec UserProvider)
  List<CaseItem> getFavoriteCases(List<String> favoriteCaseIds) {
    return _cases.where((caseItem) => favoriteCaseIds.contains(caseItem.id)).toList();
  }
  
  // Charger toutes les cases
  Future<bool> loadCases() async {
    _setLoading(true);
    _clearError();
    
    try {
      _cases = await ApiService.getCases();
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }
  
  // Créer une nouvelle case
  Future<bool> createCase(CaseItem caseItem) async {
    _setLoading(true);
    _clearError();
    
    try {
      final newCase = await ApiService.createCase(caseItem);
      _cases.add(newCase);
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }
  
  // Mettre à jour une case
  Future<bool> updateCase(CaseItem caseItem) async {
    _setLoading(true);
    _clearError();
    
    try {
      final updatedCase = await ApiService.updateCase(caseItem.id, caseItem);
      final index = _cases.indexWhere((c) => c.id == caseItem.id);
      if (index != -1) {
        _cases[index] = updatedCase;
      }
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }
  
  // Supprimer une case
  Future<bool> deleteCase(String caseId) async {
    _setLoading(true);
    _clearError();
    
    try {
      await ApiService.deleteCase(caseId);
      _cases.removeWhere((caseItem) => caseItem.id == caseId);
      if (_selectedCase?.id == caseId) {
        _selectedCase = null;
      }
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }
  
  // Sélectionner une case
  void selectCase(CaseItem? caseItem) {
    _selectedCase = caseItem;
    notifyListeners();
  }
  
  // Désélectionner la case
  void deselectCase() {
    _selectedCase = null;
    notifyListeners();
  }
  
  // Mettre à jour les données d'une case localement
  void updateCaseData(String caseId, Map<String, dynamic> data) {
    final index = _cases.indexWhere((c) => c.id == caseId);
    if (index != -1) {
      _cases[index] = _cases[index].copyWith(
        data: {..._cases[index].data, ...data},
        updatedAt: DateTime.now(),
      );
      if (_selectedCase?.id == caseId) {
        _selectedCase = _cases[index];
      }
      notifyListeners();
    }
  }
  
  // Activer/Désactiver une case
  void toggleCaseActive(String caseId) {
    final index = _cases.indexWhere((c) => c.id == caseId);
    if (index != -1) {
      _cases[index] = _cases[index].copyWith(
        isActive: !_cases[index].isActive,
        updatedAt: DateTime.now(),
      );
      if (_selectedCase?.id == caseId) {
        _selectedCase = _cases[index];
      }
      notifyListeners();
    }
  }
  
  // Ajouter un tag à une case
  void addTagToCase(String caseId, String tag) {
    final index = _cases.indexWhere((c) => c.id == caseId);
    if (index != -1 && !_cases[index].tags.contains(tag)) {
      _cases[index] = _cases[index].copyWith(
        tags: [..._cases[index].tags, tag],
        updatedAt: DateTime.now(),
      );
      if (_selectedCase?.id == caseId) {
        _selectedCase = _cases[index];
      }
      notifyListeners();
    }
  }
  
  // Retirer un tag d'une case
  void removeTagFromCase(String caseId, String tag) {
    final index = _cases.indexWhere((c) => c.id == caseId);
    if (index != -1) {
      _cases[index] = _cases[index].copyWith(
        tags: _cases[index].tags.where((t) => t != tag).toList(),
        updatedAt: DateTime.now(),
      );
      if (_selectedCase?.id == caseId) {
        _selectedCase = _cases[index];
      }
      notifyListeners();
    }
  }
  
  // Rechercher des cases
  List<CaseItem> searchCases(String query) {
    if (query.isEmpty) return _cases;
    
    final lowerQuery = query.toLowerCase();
    return _cases.where((caseItem) {
      return caseItem.title.toLowerCase().contains(lowerQuery) ||
             caseItem.description.toLowerCase().contains(lowerQuery) ||
             caseItem.category.toLowerCase().contains(lowerQuery) ||
             caseItem.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
    }).toList();
  }
  
  // Obtenir les cases par tags
  List<CaseItem> getCasesByTags(List<String> tags) {
    if (tags.isEmpty) return _cases;
    
    return _cases.where((caseItem) {
      return caseItem.tags.any((tag) => tags.contains(tag));
    }).toList();
  }
  
  // Obtenir les statistiques des cases
  Map<String, dynamic> getCaseStatistics() {
    final totalCases = _cases.length;
    final activeCases = _cases.where((c) => c.isActive).length;
    final categories = _cases.map((c) => c.category).toSet().length;
    
    final categoryCount = <String, int>{};
    for (final caseItem in _cases) {
      categoryCount[caseItem.category] = (categoryCount[caseItem.category] ?? 0) + 1;
    }
    
    return {
      'total': totalCases,
      'active': activeCases,
      'inactive': totalCases - activeCases,
      'categories': categories,
      'categoryBreakdown': categoryCount,
    };
  }
  
  // Réinitialiser l'erreur
  void _clearError() {
    _error = null;
    notifyListeners();
  }
  
  // Définir l'état de chargement
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
  
  // Définir l'erreur
  void _setError(String error) {
    _error = error;
    notifyListeners();
  }
  
  // Réinitialiser le provider
  void reset() {
    _cases = [];
    _selectedCase = null;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}
