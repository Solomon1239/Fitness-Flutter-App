import 'package:ads_app_fitness_model/data/models/achivement_model.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AchievementCard extends StatelessWidget {
  final AchievementModel achievement;

  const AchievementCard({super.key, required this.achievement});

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: achievement.received ? 1 : 0.6,
      child: Padding(
        padding: EdgeInsets.only(left: 16.sp, right: 16.sp, bottom: 8.sp),
        child: Container(
          padding: EdgeInsets.zero,
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14.sp),
                child: Image.asset(achievement.image, height: 80.sp),
              ),
              8.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(achievement.title, fontSize: 18.sp, fontWeight: FontWeight.w700),
                    Row(
                      children: [
                        Expanded(
                          child: AppText(
                            achievement.description,
                            center: false,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
