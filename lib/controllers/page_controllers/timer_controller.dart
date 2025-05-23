import 'dart:async';
import 'package:ads_app_fitness_model/controllers/common/achivement_controller.dart';
import 'package:get/get.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:ads_app_fitness_model/data/repositories/get_storage_repository.dart';

class TimerController extends GetxController {
  static const _keyRest = 'timer_restSeconds';
  static const _keyWork = 'timer_workoutSeconds';
  static const _keyAuto = 'timer_autoStart';
  static const _keySignal = 'timer_signalAtEnd';

  final _repo = GetStorageRepository<dynamic>();
  final _ach = Get.find<AchievementController>();

  static const int defaultRestSeconds = 30;
  static const int defaultWorkSeconds = 30;

  final RxBool _isWorkPhase = true.obs;
  final RxInt _timeLeft = defaultWorkSeconds.obs;
  final RxBool _isRunning = false.obs;
  final RxInt _workoutSeconds = defaultWorkSeconds.obs;
  final RxInt _restSeconds = defaultRestSeconds.obs;
  final RxBool _autoStart = false.obs;
  final RxBool _signalAtEnd = true.obs;
  final RxInt _burnedDuringTraining = 0.obs;

  Timer? _ticker;
  int _setsCompleted = 0;

  bool get isWorkPhase => _isWorkPhase.value;
  int get timeLeft => _timeLeft.value;
  bool get isRunning => _isRunning.value;
  int get workoutSeconds => _workoutSeconds.value;
  int get restSeconds => _restSeconds.value;
  bool get autoStart => _autoStart.value;
  bool get signalAtEnd => _signalAtEnd.value;
  int get burnedDuringTraining => _burnedDuringTraining.value;

  @override
  Future<void> onInit() async {
    super.onInit();
    final work = await _repo.readSingleElement<int>(storageKey: _keyWork);
    final rest = await _repo.readSingleElement<int>(storageKey: _keyRest);
    final auto = await _repo.readSingleElement<bool>(storageKey: _keyAuto);
    final signal = await _repo.readSingleElement<bool>(storageKey: _keySignal);

    _workoutSeconds.value = work ?? defaultWorkSeconds;
    _restSeconds.value = rest ?? defaultRestSeconds;
    _autoStart.value = auto ?? false;
    _signalAtEnd.value = signal ?? true;
    _timeLeft.value = isWorkPhase ? workoutSeconds : restSeconds;
  }

  void start() {
    if (isRunning) return;
    _isRunning.value = true;
    _ticker = Timer.periodic(Duration(seconds: 1), (_) {
      if (_timeLeft.value > 0) {
        _timeLeft.value--;
      } else {
        _ticker?.cancel();
        _isRunning.value = false;
        if (signalAtEnd) FlutterRingtonePlayer().playNotification();

        _isWorkPhase.value = !_isWorkPhase.value;
        if (!isWorkPhase) {
          _setsCompleted++;
          _ach.incrementProgress(11, 1);
        }
        _timeLeft.value = isWorkPhase ? workoutSeconds : restSeconds;
        if (autoStart) start();
      }
    });
  }

  void stop() {
    _ticker?.cancel();
    _isRunning.value = false;
  }

  void addSeconds(int s) {
    _timeLeft.value += s;
  }

  void resetToCurrentPhase() {
    stop();
    _timeLeft.value = isWorkPhase ? workoutSeconds : restSeconds;
    if (autoStart) start();
  }

  void setWorkoutSeconds(int seconds) {
    _workoutSeconds.value = seconds;
    _repo.writeSingleElement(storageKey: _keyWork, element: seconds);
    if (isWorkPhase) resetToCurrentPhase();
  }

  void setRestSeconds(int seconds) {
    _restSeconds.value = seconds;
    _repo.writeSingleElement(storageKey: _keyRest, element: seconds);
    if (!isWorkPhase) resetToCurrentPhase();
  }

  void toggleAutoStart(bool val) {
    _autoStart.value = val;
    _repo.writeSingleElement(storageKey: _keyAuto, element: val);
  }

  void toggleSignalAtEnd(bool val) {
    _signalAtEnd.value = val;
    _repo.writeSingleElement(storageKey: _keySignal, element: val);
  }

  void setBurned(int calories) {
    _burnedDuringTraining.value = calories;
    _ach.incrementProgress(2, calories);
  }
}
