import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user.dart';
import '../models/case_item.dart';
import '../models/chat_message.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000/api'; // À adapter selon votre backend
  
  // Headers pour les requêtes
  static Map<String, String> _headers({String? token}) {
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    
    return headers;
  }

  // ===== USER SERVICES =====
  
  static Future<List<User>> getUsers() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/users'),
        headers: _headers(),
      );
      
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => User.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching users: $e');
    }
  }

  static Future<User> createUser(User user) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/users'),
        headers: _headers(),
        body: json.encode(user.toJson()),
      );
      
      if (response.statusCode == 201) {
        return User.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create user: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating user: $e');
    }
  }

  static Future<User> updateUser(String id, User user) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/users/$id'),
        headers: _headers(),
        body: json.encode(user.toJson()),
      );
      
      if (response.statusCode == 200) {
        return User.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update user: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating user: $e');
    }
  }

  // ===== CASE SERVICES =====
  
  static Future<List<CaseItem>> getCases() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/cases'),
        headers: _headers(),
      );
      
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => CaseItem.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load cases: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching cases: $e');
    }
  }

  static Future<CaseItem> createCase(CaseItem caseItem) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/cases'),
        headers: _headers(),
        body: json.encode(caseItem.toJson()),
      );
      
      if (response.statusCode == 201) {
        return CaseItem.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create case: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error creating case: $e');
    }
  }

  static Future<CaseItem> updateCase(String id, CaseItem caseItem) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/cases/$id'),
        headers: _headers(),
        body: json.encode(caseItem.toJson()),
      );
      
      if (response.statusCode == 200) {
        return CaseItem.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update case: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error updating case: $e');
    }
  }

  static Future<void> deleteCase(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/cases/$id'),
        headers: _headers(),
      );
      
      if (response.statusCode != 200) {
        throw Exception('Failed to delete case: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error deleting case: $e');
    }
  }

  // ===== CHAT SERVICES =====
  
  static Future<List<ChatMessage>> getChatMessages(String caseId, String userId) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/chat/$caseId/$userId'),
        headers: _headers(),
      );
      
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => ChatMessage.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load chat messages: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching chat messages: $e');
    }
  }

  static Future<ChatMessage> sendMessage(ChatMessage message) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/chat'),
        headers: _headers(),
        body: json.encode(message.toJson()),
      );
      
      if (response.statusCode == 201) {
        return ChatMessage.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to send message: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error sending message: $e');
    }
  }
}
