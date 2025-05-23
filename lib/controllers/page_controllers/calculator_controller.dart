import 'package:ads_app_fitness_model/controllers/common/achivement_controller.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import 'package:ads_app_fitness_model/data/models/calorie_entry_model.dart';
import 'package:ads_app_fitness_model/data/repositories/get_storage_repository.dart';

class CalculatorController extends GetxController {
  static const _storageKey = 'calorieEntries';
  final _repo = GetStorageRepository<CalorieEntryModel>();
  final _ach = Get.find<AchievementController>();

  final RxInt _monthOffset = 0.obs;
  final Rx<DateTime> _selectedDate = DateTime.now().obs;
  final RxList<CalorieEntryModel> _entries = <CalorieEntryModel>[].obs;

  int get goalCalories => 800;
  int get monthOffset => _monthOffset.value;
  DateTime get selectedDate => _selectedDate.value;

  DateTime get currentMonth {
    final now = DateTime.now();
    return DateTime(now.year, now.month + monthOffset);
  }

  List<DateTime> get monthDays {
    final m = currentMonth;
    final last = DateTime(m.year, m.month + 1, 0);
    return List.generate(last.day, (i) => DateTime(m.year, m.month, i + 1));
  }

  List<CalorieEntryModel> get entriesForSelectedDay =>
      _entries.where((e) {
        final d = e.date;
        return d.year == selectedDate.year &&
            d.month == selectedDate.month &&
            d.day == selectedDate.day;
      }).toList();

  int get eatenCalories => entriesForSelectedDay
      .where((e) => e.isMeal)
      .fold(0, (s, e) => s + e.calories);

  int get burnedCalories => entriesForSelectedDay
      .where((e) => !e.isMeal)
      .fold(0, (s, e) => s + e.calories);

  double get progress =>
      burnedCalories / (goalCalories == 0 ? 1 : goalCalories).toDouble();

  @override
  Future<void> onInit() async {
    super.onInit();
    final stored = await _repo.readList(
      storageKey: _storageKey,
      fromJson: CalorieEntryModel.fromJson,
    );
    _entries.assignAll(stored);
  }

  void selectDate(DateTime date) {
    _selectedDate.value = date;
  }

  void setMonthOffset(int offset) {
    _monthOffset.value = offset;
    final days = monthDays;
    var day = selectedDate.day;
    if (day > days.length) day = days.length;
    _selectedDate.value = DateTime(currentMonth.year, currentMonth.month, day);
  }

  Future<void> _saveAll() async {
    await _repo.writeList(storageKey: _storageKey, elements: _entries.toList());
  }

  Future<void> addEntry({
    required bool isMeal,
    required String subtype,
    required String description,
    required int calories,
  }) async {
    final entry = CalorieEntryModel(
      id: const Uuid().v4(),
      date: selectedDate,
      isMeal: isMeal,
      subtype: subtype,
      description: description,
      calories: calories,
    );
    _entries.add(entry);
    await _saveAll();

    if (isMeal) {
      _ach.incrementProgress(1, 1);

      final mealsToday =
          _entries
              .where(
                (e) =>
                    e.isMeal &&
                    e.date.year == selectedDate.year &&
                    e.date.month == selectedDate.month &&
                    e.date.day == selectedDate.day,
              )
              .length;
      if (mealsToday == 1) {
        _ach.incrementProgress(3, 1);
      }
    } else {
      _ach.incrementProgress(4, 1);
    }

    _ach.incrementProgress(2, calories);

    _ach.incrementProgress(6, 1);
  }

  Future<void> updateEntry(CalorieEntryModel updated) async {
    final idx = _entries.indexWhere((e) => e.id == updated.id);
    if (idx != -1) {
      _entries[idx] = updated;
      await _saveAll();
    }
  }

  Future<void> removeEntry(String id) async {
    _entries.removeWhere((e) => e.id == id);
    await _saveAll();
  }
}
