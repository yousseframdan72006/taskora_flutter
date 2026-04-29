import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/di/service_locator.dart';
import 'core/helpers/shared_pref_helper.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';
import 'core/theming/app_theme.dart';
import 'core/services/push_notifications_service.dart';
import 'package:easy_localization/easy_localization.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp();
  await PushNotificationsService.init();
  setupServiceLocator();

  final isLoggedIn = await SharedPrefHelper.isLoggedIn();
  final hasWorkspace = await SharedPrefHelper.getHasWorkspace();
  final lang = await SharedPrefHelper.getLanguage();

  if (isLoggedIn) {
    // Ensure token is registered with backend on app start
    PushNotificationsService.registerDeviceToken();
  }

  String initialRoute = Routes.languageSelection;
  if (lang != null) {
    if (isLoggedIn) {
      initialRoute = hasWorkspace ? Routes.workspaceDashboard : Routes.createWorkspace;
    } else {
      initialRoute = Routes.login;
    }
  }

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: lang != null ? Locale(lang) : const Locale('en'),
      child: TaskoraApp(initialRoute: initialRoute),
    ),
  );
}

class TaskoraApp extends StatefulWidget {
  final String initialRoute;
  const TaskoraApp({super.key, required this.initialRoute});

  static final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.system);

  @override
  State<TaskoraApp> createState() => _TaskoraAppState();
}

class _TaskoraAppState extends State<TaskoraApp> {
  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final themeStr = await SharedPrefHelper.getThemeMode();
    if (themeStr == 'light') {
      TaskoraApp.themeNotifier.value = ThemeMode.light;
    } else if (themeStr == 'dark') {
      TaskoraApp.themeNotifier.value = ThemeMode.dark;
    } else {
      TaskoraApp.themeNotifier.value = ThemeMode.system;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: TaskoraApp.themeNotifier,
      builder: (context, mode, child) {
        return ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, _) {
            return MaterialApp(
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              title: 'Taskora',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode: mode,
              navigatorKey: AppRouter.navigatorKey,
              onGenerateRoute: AppRouter.generateRoute,
              initialRoute: widget.initialRoute,
            );
          },
        );
      },
    );
  }
}
