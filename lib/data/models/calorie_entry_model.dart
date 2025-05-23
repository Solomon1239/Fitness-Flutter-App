import 'package:flutter/foundation.dart';

class CalorieEntryModel {
  final String id;
  final DateTime date;
  final bool isMeal;
  final String subtype;
  final String description;
  final int calories;

  CalorieEntryModel({
    required this.id,
    required this.date,
    required this.isMeal,
    required this.subtype,
    required this.description,
    required this.calories,
  });

  CalorieEntryModel copyWith({
    String? id,
    DateTime? date,
    bool? isMeal,
    String? subtype,
    String? description,
    int? calories,
  }) {
    return CalorieEntryModel(
      id: id ?? this.id,
      date: date ?? this.date,
      isMeal: isMeal ?? this.isMeal,
      subtype: subtype ?? this.subtype,
      description: description ?? this.description,
      calories: calories ?? this.calories,
    );
  }

  factory CalorieEntryModel.fromJson(Map<String, dynamic> json) {
    return CalorieEntryModel(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      isMeal: json['isMeal'] as bool,
      subtype: json['subtype'] as String,
      description: json['description'] as String,
      calories: json['calories'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'isMeal': isMeal,
      'subtype': subtype,
      'description': description,
      'calories': calories,
    };
  }
}
