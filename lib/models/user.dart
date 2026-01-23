class User {
  final String id;
  final String firstName;
  final String lastName;
  final String gender; // 'male' ou 'female'
  final String email;
  final String password;
  final int age;
  final String place;
  final bool? isVeiled; // null pour les hommes
  final String profileImage;
  final DateTime createdAt;
  final Map<String, dynamic> preferences;
  final List<String> favoriteCases;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.email,
    required this.password,
    this.age = 0,
    this.place = '',
    this.isVeiled,
    this.profileImage = '',
    required this.createdAt,
    this.preferences = const {},
    this.favoriteCases = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'] ?? '',
      firstName: json['firstName'] ?? json['first_name'] ?? '',
      lastName: json['lastName'] ?? json['last_name'] ?? '',
      gender: json['gender'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      age: json['age'] ?? 0,
      place: json['place'] ?? '',
      isVeiled: json['isVeiled'] ?? json['is_veiled'],
      profileImage: json['profileImage'] ?? json['profile_image'] ?? '',
      createdAt: json['createdAt'] is String 
        ? DateTime.parse(json['createdAt'] ?? json['created_at'] ?? DateTime.now().toIso8601String())
        : (json['createdAt'] as DateTime? ?? DateTime.now()),
      preferences: Map<String, dynamic>.from(json['preferences'] ?? {}),
      favoriteCases: List<String>.from(json['favoriteCases'] ?? json['favorite_cases'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'gender': gender,
      'email': email,
      'password': password,
      'age': age,
      'place': place,
      'isVeiled': isVeiled,
      'profileImage': profileImage,
      'createdAt': createdAt.toIso8601String(),
      'preferences': preferences,
      'favoriteCases': favoriteCases,
    };
  }

  User copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? gender,
    String? email,
    String? password,
    int? age,
    String? place,
    bool? isVeiled,
    String? profileImage,
    DateTime? createdAt,
    Map<String, dynamic>? preferences,
    List<String>? favoriteCases,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      gender: gender ?? this.gender,
      email: email ?? this.email,
      password: password ?? this.password,
      age: age ?? this.age,
      place: place ?? this.place,
      isVeiled: isVeiled ?? this.isVeiled,
      profileImage: profileImage ?? this.profileImage,
      createdAt: createdAt ?? this.createdAt,
      preferences: preferences ?? this.preferences,
      favoriteCases: favoriteCases ?? this.favoriteCases,
    );
  }

  // Getters pour la compatibilité avec le code existant
  String get name => '$firstName $lastName';
  
  // Pour la compatibilité avec le UserProvider
  bool get isFemale => gender == 'female';
}
