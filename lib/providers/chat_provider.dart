import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';
import '../services/api_service.dart';

class ChatProvider with ChangeNotifier {
  List<ChatMessage> _messages = [];
  bool _isLoading = false;
  bool _isSending = false;
  String? _error;
  String? _currentCaseId;
  String? _currentUserId;
  
  // Getters
  List<ChatMessage> get messages => _messages;
  bool get isLoading => _isLoading;
  bool get isSending => _isSending;
  String? get error => _error;
  String? get currentCaseId => _currentCaseId;
  String? get currentUserId => _currentUserId;
  
  // Obtenir les messages de l'utilisateur
  List<ChatMessage> get userMessages {
    return _messages.where((message) => message.isUserMessage).toList();
  }
  
  // Obtenir les réponses du bot
  List<ChatMessage> get botMessages {
    return _messages.where((message) => !message.isUserMessage).toList();
  }
  
  // Charger les messages pour une case spécifique
  Future<bool> loadMessages(String caseId, String userId) async {
    _setLoading(true);
    _clearError();
    _currentCaseId = caseId;
    _currentUserId = userId;
    
    try {
      _messages = await ApiService.getChatMessages(caseId, userId);
      _setLoading(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);
      return false;
    }
  }
  
  // Envoyer un message
  Future<bool> sendMessage(String message, String caseId, String userId) async {
    if (message.trim().isEmpty) return false;
    
    _setSending(true);
    _clearError();
    
    // Ajouter le message de l'utilisateur immédiatement
    final userMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      caseId: caseId,
      userId: userId,
      message: message,
      response: '', // Sera rempli par la réponse du bot
      isUserMessage: true,
      timestamp: DateTime.now(),
    );
    
    _messages.add(userMessage);
    notifyListeners();
    
    try {
      // Simuler ou appeler l'API pour obtenir la réponse
      final botResponse = await _generateBotResponse(message, caseId);
      
      // Créer le message du bot
      final botMessage = ChatMessage(
        id: (DateTime.now().millisecondsSinceEpoch + 1).toString(),
        caseId: caseId,
        userId: userId,
        message: message,
        response: botResponse,
        isUserMessage: false,
        timestamp: DateTime.now(),
      );
      
      _messages.add(botMessage);
      
      // Envoyer à l'API (optionnel)
      try {
        await ApiService.sendMessage(userMessage);
      } catch (e) {
        // Continuer même si l'API échoue
        print('Failed to save message to API: $e');
      }
      
      _setSending(false);
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      _setSending(false);
      // Retirer le message utilisateur en cas d'erreur
      _messages.remove(userMessage);
      notifyListeners();
      return false;
    }
  }
  
  // Générer une réponse du bot (simulation)
  Future<String> _generateBotResponse(String message, String caseId) async {
    // Simuler un délai de traitement
    await Future.delayed(const Duration(milliseconds: 1000));
    
    final lowerMessage = message.toLowerCase();
    
    // Réponses basées sur la catégorie de la case
    switch (caseId) {
      case 'kitchen':
        if (lowerMessage.contains('acheté') || lowerMessage.contains('achete')) {
          return 'Parfait ! J\'ai bien noté vos achats. Voulez-vous que je les ajoute à votre liste de courses ?';
        } else if (lowerMessage.contains('recette') || lowerMessage.contains('cuisine')) {
          return 'Je peux vous aider avec des recettes ! Quels ingrédients avez-vous disponibles ?';
        } else if (lowerMessage.contains('stock') || lowerMessage.contains('reste')) {
          return 'Laissez-moi vérifier votre stock actuel... Je vous montre ce qui est disponible.';
        } else {
          return 'Je suis là pour vous aider dans la cuisine ! Dites-moi ce que vous avez acheté ou ce dont vous avez besoin.';
        }
        
      case 'budget':
        if (lowerMessage.contains('dépense') || lowerMessage.contains('dépensé')) {
          return 'J\'ai bien enregistré votre dépense. Souhaitez-vous catégoriser cette dépense ?';
        } else if (lowerMessage.contains('revenu') || lowerMessage.contains('salaire')) {
          return 'Excellent ! J\'ai ajouté ce revenu à votre budget. Voulez-vous voir votre solde actuel ?';
        } else if (lowerMessage.contains('solde') || lowerMessage.contains('total')) {
          return 'Je calcule votre solde actuel... Un instant, je vous prépare le résumé.';
        } else {
          return 'Je peux vous aider à gérer votre budget. Dites-moi vos dépenses ou revenus !';
        }
        
      case 'bedroom':
        if (lowerMessage.contains('rangement') || lowerMessage.contains('organiser')) {
          return 'Je peux vous aider à organiser votre chambre ! Par où souhaitez-vous commencer ?';
        } else if (lowerMessage.contains('linge') || lowerMessage.contains('vêtement')) {
          return 'J\'ai noté votre demande concernant le linge. Voulez-vous que je vous rappelle quand faire la lessive ?';
        } else {
          return 'Votre chambre est votre espace personnel. Comment puis-je vous aider à l\'organiser ?';
        }
        
      default:
        // Réponses génériques
        if (lowerMessage.contains('bonjour') || lowerMessage.contains('salut')) {
          return 'Bonjour ! Je suis votre assistant Smart Mirror. Comment puis-je vous aider aujourd\'hui ?';
        } else if (lowerMessage.contains('merci')) {
          return 'De rien ! Je suis là pour vous rendre la vie plus facile. Autre chose ?';
        } else if (lowerMessage.contains('aide') || lowerMessage.contains('help')) {
          return 'Je peux vous aider à gérer vos achats, votre budget, et organiser votre espace. Dites-moi ce dont vous avez besoin !';
        } else {
          return 'Je comprends votre demande. Je suis là pour vous aider avec votre Smart Mirror. Pouvez-vous être plus précis ?';
        }
    }
  }
  
  // Effacer tous les messages
  void clearMessages() {
    _messages.clear();
    notifyListeners();
  }
  
  // Effacer les messages pour une case spécifique
  void clearCaseMessages(String caseId) {
    _messages.removeWhere((message) => message.caseId == caseId);
    notifyListeners();
  }
  
  // Supprimer un message spécifique
  void deleteMessage(String messageId) {
    _messages.removeWhere((message) => message.id == messageId);
    notifyListeners();
  }
  
  // Mettre à jour un message
  void updateMessage(ChatMessage updatedMessage) {
    final index = _messages.indexWhere((message) => message.id == updatedMessage.id);
    if (index != -1) {
      _messages[index] = updatedMessage;
      notifyListeners();
    }
  }
  
  // Obtenir les messages récents (derniers 24h)
  List<ChatMessage> getRecentMessages() {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    
    return _messages.where((message) => message.timestamp.isAfter(yesterday)).toList();
  }
  
  // Obtenir le nombre de messages aujourd'hui
  int getTodayMessageCount() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    
    return _messages.where((message) => message.timestamp.isAfter(today)).length;
  }
  
  // Obtenir les statistiques de chat
  Map<String, dynamic> getChatStatistics() {
    final totalMessages = _messages.length;
    final userMessagesCount = userMessages.length;
    final botMessagesCount = botMessages.length;
    
    return {
      'total': totalMessages,
      'userMessages': userMessagesCount,
      'botMessages': botMessagesCount,
      'todayMessages': getTodayMessageCount(),
      'recentMessages': getRecentMessages().length,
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
  
  // Définir l'état d'envoi
  void _setSending(bool sending) {
    _isSending = sending;
    notifyListeners();
  }
  
  // Définir l'erreur
  void _setError(String error) {
    _error = error;
    notifyListeners();
  }
  
  // Réinitialiser le provider
  void reset() {
    _messages = [];
    _isLoading = false;
    _isSending = false;
    _error = null;
    _currentCaseId = null;
    _currentUserId = null;
    notifyListeners();
  }
}
