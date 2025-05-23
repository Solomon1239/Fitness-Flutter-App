import 'package:flutter/foundation.dart';

class AchievementModel {
  final int id;
  final String image;
  final String title;
  final String description;
  final int currentCount;
  final int goalCount;
  bool received;

  AchievementModel({
    required this.id,
    required this.image,
    required this.title,
    required this.description,
    this.currentCount = 0,
    required this.goalCount,
    this.received = false,
  });

  AchievementModel copyWith({
    int? id,
    String? image,
    String? title,
    String? description,
    int? currentCount,
    int? goalCount,
    bool? received,
  }) {
    return AchievementModel(
      id: id ?? this.id,
      image: image ?? this.image,
      title: title ?? this.title,
      description: description ?? this.description,
      currentCount: currentCount ?? this.currentCount,
      goalCount: goalCount ?? this.goalCount,
      received: received ?? this.received,
    );
  }

  factory AchievementModel.fromJson(Map<String, dynamic> json) {
    return AchievementModel(
      id: json['id'] as int,
      image: json['image'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      currentCount: json['currentCount'] as int? ?? 0,
      goalCount: json['goalCount'] as int,
      received: json['received'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'title': title,
      'description': description,
      'currentCount': currentCount,
      'goalCount': goalCount,
      'received': received,
    };
  }
}

final List<AchievementModel> defaultAchievements = [
  AchievementModel(
    id: 1,
    image: 'assets/images/cup.png',
    title: 'First Meal Logged',
    description: 'Log your very first meal.',
    goalCount: 1,
  ),
  AchievementModel(
    id: 2,
    image: 'assets/images/cup.png',
    title: 'Burn 500 Calories',
    description: 'Accumulate a total of 500 burned calories.',
    goalCount: 500,
  ),
  AchievementModel(
    id: 3,
    image: 'assets/images/cup.png',
    title: 'Seven-Day Meal Streak',
    description: 'Log at least one meal each day for 7 consecutive days.',
    goalCount: 7,
  ),
  AchievementModel(
    id: 4,
    image: 'assets/images/cup.png',
    title: 'Ten Workouts Completed',
    description: 'Add 10 workout entries.',
    goalCount: 10,
  ),
  AchievementModel(
    id: 9,
    image: 'assets/images/cup.png',
    title: 'First Exercise Viewed',
    description: 'Open the details of any exercise for the first time.',
    goalCount: 1,
  ),
  AchievementModel(
    id: 10,
    image: 'assets/images/cup.png',
    title: 'View 10 Exercises',
    description: 'View the details of 10 different exercises.',
    goalCount: 10,
  ),
  AchievementModel(
    id: 11,
    image: 'assets/images/cup.png',
    title: 'Complete 5 Sets',
    description: 'Finish 5 full work+rest intervals in the timer.',
    goalCount: 5,
  ),
  AchievementModel(
    id: 6,
    image: 'assets/images/cup.png',
    title: 'Log 100 Entries',
    description: 'Create 100 total entries (meals + workouts).',
    goalCount: 100,
  ),
];
