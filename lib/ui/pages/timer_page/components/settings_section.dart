part of '../timer_page.dart';

class SettingsSection extends StatelessWidget {
  final TimerController controller;

  const SettingsSection({required this.controller, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(
          () => DurationSetting(
            label: 'Duration of work',
            value: controller.workoutSeconds,
            gradientColor: AppColors.purple,
            onChanged: controller.setWorkoutSeconds,
          ),
        ),
        SizedBox(height: 12.h),
        Obx(
          () => DurationSetting(
            label: 'Duration of rest',
            value: controller.restSeconds,
            gradientColor: AppColors.green,
            onChanged: controller.setRestSeconds,
          ),
        ),
        SizedBox(height: 12.h),
        Obx(
          () => SwitchSetting(
            label: 'Auto start timer',
            value: controller.autoStart,
            onChanged: controller.toggleAutoStart,
            activeColor: AppColors.purple,
          ),
        ),
        SizedBox(height: 12.h),
        Obx(
          () => SwitchSetting(
            label: 'Signal at the end',
            value: controller.signalAtEnd,
            onChanged: controller.toggleSignalAtEnd,
            activeColor: AppColors.green,
          ),
        ),
      ],
    );
  }
}
