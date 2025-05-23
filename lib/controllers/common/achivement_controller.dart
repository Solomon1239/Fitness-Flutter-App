// lib/controllers/common/achievement_controller.dart

import 'package:ads_app_fitness_model/data/models/achivement_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ads_app_fitness_model/data/repositories/get_storage_repository.dart';
import 'package:ads_app_fitness_model/ui/style.dart';

class AchievementController extends GetxController {
  static const _storageKey = 'achievements';
  final _repo = GetStorageRepository<AchievementModel>();

  final RxList<AchievementModel> achievements = <AchievementModel>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    final stored = await _repo.readList(
      storageKey: _storageKey,
      fromJson: AchievementModel.fromJson,
    );
    if (stored.isEmpty) {
      achievements.assignAll(defaultAchievements);
    } else {
      achievements.assignAll(stored);
    }
  }

  Future<void> _save() async {
    await _repo.writeList(
      storageKey: _storageKey,
      elements: achievements.toList(),
    );
  }

  /// Increment progress of achievement [id] by [amount].
  /// If unlocked now, shows top notification.
  void incrementProgress(int id, int amount) {
    final idx = achievements.indexWhere((a) => a.id == id);
    if (idx == -1) return;

    final a = achievements[idx];
    final wasReceived = a.received;
    final newCount = (a.currentCount + amount).clamp(0, a.goalCount);
    final newReceived = newCount >= a.goalCount;

    achievements[idx] = a.copyWith(
      currentCount: newCount,
      received: newReceived,
    );
    _save();

    if (!wasReceived && newReceived) {
      Get.snackbar(
        'Achievement Unlocked!',
        a.title,
        snackPosition: SnackPosition.TOP,
        backgroundColor: AppColors.purple.withOpacity(0.9),
        colorText: Colors.white,
        margin: EdgeInsets.all(12),
        borderRadius: 8,
        animationDuration: Duration(milliseconds: 300),
        duration: Duration(seconds: 2),
      );
    }
  }
}
