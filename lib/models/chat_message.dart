class ChatMessage {
  final String id;
  final String caseId;
  final String userId;
  final String message;
  final String response;
  final bool isUserMessage;
  final DateTime timestamp;
  final Map<String, dynamic> metadata;

  ChatMessage({
    required this.id,
    required this.caseId,
    required this.userId,
    required this.message,
    required this.response,
    required this.isUserMessage,
    required this.timestamp,
    this.metadata = const {},
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      id: json['_id'] ?? json['id'] ?? '',
      caseId: json['caseId'] ?? '',
      userId: json['userId'] ?? '',
      message: json['message'] ?? '',
      response: json['response'] ?? '',
      isUserMessage: json['isUserMessage'] ?? false,
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      metadata: Map<String, dynamic>.from(json['metadata'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'caseId': caseId,
      'userId': userId,
      'message': message,
      'response': response,
      'isUserMessage': isUserMessage,
      'timestamp': timestamp.toIso8601String(),
      'metadata': metadata,
    };
  }

  ChatMessage copyWith({
    String? id,
    String? caseId,
    String? userId,
    String? message,
    String? response,
    bool? isUserMessage,
    DateTime? timestamp,
    Map<String, dynamic>? metadata,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      caseId: caseId ?? this.caseId,
      userId: userId ?? this.userId,
      message: message ?? this.message,
      response: response ?? this.response,
      isUserMessage: isUserMessage ?? this.isUserMessage,
      timestamp: timestamp ?? this.timestamp,
      metadata: metadata ?? this.metadata,
    );
  }
}
