import 'package:ads_app_fitness_model/controllers/page_controllers/calculator_controller.dart';
import 'package:ads_app_fitness_model/data/models/calorie_entry_model.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_svg.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/app_text.dart';
import 'package:ads_app_fitness_model/ui/widgets/common/custom_bounce_effect.dart';
import 'package:ads_app_fitness_model/ui/widgets/layout/page_layout.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

part 'components/header.dart';
part 'components/meal_workout_toggle.dart';
part 'components/meal_subtoggle.dart';
part 'components/description_section.dart';
part 'components/calories_picker_section.dart';
part 'components/calories_picker_dialog.dart';
part 'components/save_button.dart';

class AddHistoryPage extends StatefulWidget {
  final CalorieEntryModel? entry;
  const AddHistoryPage({Key? key, this.entry}) : super(key: key);

  @override
  _AddHistoryPageState createState() => _AddHistoryPageState();
}

class _AddHistoryPageState extends State<AddHistoryPage> {
  final CalculatorController _ctrl = Get.find();
  bool _isMeal = true;
  int _mealIdx = 0;
  final _descController = TextEditingController();
  int _calories = 0;
  final _meals = ['breakfast', 'lunch', 'dinner'];

  @override
  void initState() {
    super.initState();
    final e = widget.entry;
    if (e != null) {
      _isMeal = e.isMeal;
      _mealIdx = _meals.indexOf(e.subtype);
      _descController.text = e.description;
      _calories = e.calories;
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageLayout(
      bgLinearColors: [AppColors.gray, AppColors.black],
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.only(bottom: 24.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Header(onBack: Get.back),
              SizedBox(height: 16.h),
              MealWorkoutToggle(
                isMeal: _isMeal,
                onToggle: (val) => setState(() => _isMeal = val),
              ),
              if (_isMeal) ...[
                SizedBox(height: 16.h),
                MealSubToggle(
                  mealIdx: _mealIdx,
                  onChanged: (idx) => setState(() => _mealIdx = idx),
                ),
              ],
              SizedBox(height: 16.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: AppText(
                  'Description',
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.white,
                  center: false,
                ),
              ),
              SizedBox(height: 8.h),
              DescriptionSection(controller: _descController),
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: CaloriesPickerSection(
                  calories: _calories,
                  onChanged: (val) => setState(() => _calories = val),
                ),
              ),
              SizedBox(height: 24.h),
              SaveButton(
                onSave: () {
                  final subtype = _isMeal ? _meals[_mealIdx] : 'workout';
                  if (widget.entry == null) {
                    _ctrl.addEntry(
                      isMeal: _isMeal,
                      subtype: subtype,
                      description: _descController.text,
                      calories: _calories,
                    );
                  } else {
                    final updated = widget.entry!.copyWith(
                      isMeal: _isMeal,
                      subtype: subtype,
                      description: _descController.text,
                      calories: _calories,
                    );
                    _ctrl.updateEntry(updated);
                  }
                  Get.back();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
