import 'package:ads_app_fitness_model/controllers/common/achivement_controller.dart';
import 'package:flutter/material.dart';

import 'package:flutter/services.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:logger/logger.dart';
import 'package:ads_app_fitness_model/controllers/common/app_controller.dart';
import 'package:ads_app_fitness_model/controllers/common/language_controller.dart';
import 'package:ads_app_fitness_model/data/providers/api_provider.dart';
import 'package:ads_app_fitness_model/routes.dart';
import 'package:ads_app_fitness_model/ui/style.dart';
import 'package:ads_app_fitness_model/ui/widgets/layout/layout.dart';
import 'package:ads_app_fitness_model/i18n.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
  );

  Get
    // ..put(ApiProvider(host: ''))
    ..put(AppController())
    // ..put(AppAudioController())
    ..put(AchievementController())
    ..put(LanguageController());

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  final _langController = Get.find<LanguageController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    Logger().d(state);
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder:
          (ctx, child) => GetMaterialApp(
            initialRoute: '/loading',
            getPages: AppRoutes.pages,
            builder: (ctx, child) => Layout(child: child),
            debugShowCheckedModeBanner: false,
            translations: I18n(),
            locale: _langController.locale,
            fallbackLocale: const Locale('en'),
            theme: ThemeData(
              primarySwatch: Colors.blue,
              visualDensity: VisualDensity.adaptivePlatformDensity,
              fontFamily: AppFontFamily.primary,
            ),
          ),
    );
  }
}
