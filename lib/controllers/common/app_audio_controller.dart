import 'dart:async';
import 'package:ads_app_fitness_model/data/repositories/get_storage_repository.dart';
import 'package:ads_app_fitness_model/enums.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';

class AppAudioController extends SuperController {
  final _storageRepository = GetStorageRepository<bool?>();
  final mainThemePlayer = AudioPlayer();
  final _isMainThemePlaying = RxBool(false);
  final _isMusicAvailible = RxBool(true);

  late final StreamSubscription _mainThemeListener;

  bool get isMainThemePlaying => _isMainThemePlaying.value;
  bool get isMusicAvailible => _isMusicAvailible.value;

  Future<void> _mainTheme() async {
    if (!isMusicAvailible) return;
    if (isMainThemePlaying) return;
    await mainThemePlayer.play(
      AssetSource('audio/1.mp3'),
      volume: 0.7,
      mode: GetPlatform.isIOS ? PlayerMode.lowLatency : PlayerMode.mediaPlayer,
    );
    _isMainThemePlaying.value = true;
    _mainThemeListener = mainThemePlayer.onPlayerComplete.listen((event) async {
      if (!isMusicAvailible) return;
      await mainThemePlayer.play(
        AssetSource('audio/1.mp3'),
        volume: 0.7,
        mode: GetPlatform.isIOS ? PlayerMode.lowLatency : PlayerMode.mediaPlayer,
      );
    });
  }

  @override
  void onInit() async {
    super.onInit();
    _isMusicAvailible.value =
        await _storageRepository.readSingleElement(storageKey: StorageKeys.isMusicAvalible.name) ?? true;
    Future.delayed(const Duration(seconds: 5), () => _mainTheme());
  }

  Future<void> changeMusicAvailible({bool? isAvailible}) async {
    _isMusicAvailible.value = isAvailible ?? !isMusicAvailible;
    if (isMusicAvailible) {
      await mainThemePlayer.play(
        AssetSource('audio/1.mp3'),
        volume: 0.7,
        mode: GetPlatform.isIOS ? PlayerMode.lowLatency : PlayerMode.mediaPlayer,
      );
    } else {
      await mainThemePlayer.stop();
    }
    await _storageRepository.writeSingleElement(
      storageKey: StorageKeys.isMusicAvalible.name,
      element: isMusicAvailible,
    );
  }

  @override
  void onDetached() {
    mainThemePlayer.pause();
  }

  @override
  void onInactive() {
    mainThemePlayer.pause();
  }

  @override
  void onPaused() {
    mainThemePlayer.pause();
  }

  @override
  void onResumed() {}

  @override
  void onHidden() {
    mainThemePlayer.pause();
  }

  @override
  void onClose() {
    _mainThemeListener.cancel();
    mainThemePlayer.dispose();
    super.onClose();
  }
}
