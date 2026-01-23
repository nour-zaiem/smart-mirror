class CaseItem {
  final String id;
  final String title;
  final String description;
  final String icon;
  final String category; // 'kitchen', 'budget', 'bedroom', etc.
  final Color color;
  final List<String> tags;
  final Map<String, dynamic> data;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  CaseItem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.category,
    required this.color,
    this.tags = const [],
    this.data = const {},
    required this.createdAt,
    required this.updatedAt,
    this.isActive = true,
  });

  factory CaseItem.fromJson(Map<String, dynamic> json) {
    return CaseItem(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      icon: json['icon'] ?? 'apps',
      category: json['category'] ?? '',
      color: Color(int.parse(json['color'] ?? '0xFF2196F3')),
      tags: List<String>.from(json['tags'] ?? []),
      data: Map<String, dynamic>.from(json['data'] ?? {}),
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toIso8601String()),
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon,
      'category': category,
      'color': color.value.toString(),
      'tags': tags,
      'data': data,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  CaseItem copyWith({
    String? id,
    String? title,
    String? description,
    String? icon,
    String? category,
    Color? color,
    List<String>? tags,
    Map<String, dynamic>? data,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return CaseItem(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      category: category ?? this.category,
      color: color ?? this.color,
      tags: tags ?? this.tags,
      data: data ?? this.data,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }
}

// Import pour Color
import 'package:flutter/material.dart';
