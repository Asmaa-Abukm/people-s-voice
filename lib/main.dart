import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/managers/locator/manager_locator.dart';
import 'package:people_voice/core/managers/route/navigator_manager.dart';
import 'package:people_voice/core/managers/route/route_manager.dart';
import 'package:people_voice/core/managers/shared_preferences/sharedPreferences_manager.dart';
import 'package:people_voice/core/resource/constants/route_const.dart';
import 'package:people_voice/core/enums/shared_preferences_keys.dart';
import 'package:people_voice/features/complaint/presentation/provider/complaint_provider.dart';
import 'package:people_voice/features/auth/presentation/provider/auth_provider.dart';
import 'package:people_voice/features/account/presentation/provider/account_provider.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/locale/language_provider.dart';
import 'package:provider/provider.dart';
import 'core/notification/firebase_notification.dart';
import 'firebase_options.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
}

FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> setupFlutterNotifications() async {
  const AndroidInitializationSettings androidSettings =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  final InitializationSettings settings = InitializationSettings(
    android: androidSettings,
    iOS: DarwinInitializationSettings(),
  );

  await flutterLocalNotificationsPlugin.initialize(settings);

  // Create Android notification channel (required for Android 8+)
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    'channel_id', // same as used in AndroidNotificationDetails
    'channel_name',
    description: 'This channel is used for important notifications.',
    importance: Importance.max,
  );
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.createNotificationChannel(channel);
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await SharedPreferencesManger.instance.initSharedPreferences();
  ManagerLocator.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Initialize theme manager
  final themeNotifier = ThemeNotifier();
  await themeNotifier.init();

  // Setup background message handler first
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Initialize local notifications
  await setupFlutterNotifications();

  // Initialize Firebase notifications after everything is set up
  await FirebaseNotifications().initNotifications();

  runApp(
    EasyLocalization(
      supportedLocales: [const Locale('ar', 'EG'), const Locale('en', 'US')],
      path: 'assets/translations',
      fallbackLocale: const Locale('ar', 'EG'),
      startLocale: const Locale('ar', 'EG'),
      saveLocale: true,
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MyApp(themeNotifier: themeNotifier);
        },
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final ThemeNotifier themeNotifier;
  
  const MyApp({super.key, required this.themeNotifier});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ComplaintProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => AccountProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider.value(value: themeNotifier),
        ChangeNotifierProvider.value(value: themeNotifier.themeManager),
      ],
      child: Builder(
        builder: (context) {
          return Consumer<LanguageProvider>(
            builder: (context, languageProvider, child) {
              return Consumer<ThemeNotifier>(
                builder: (context, themeNotifier, child) {
                  return MaterialApp(
                    useInheritedMediaQuery: true,
                    locale: context.locale,
                    theme: AppThemeData.buildTheme(LightColorScheme()),
                    darkTheme: AppThemeData.buildTheme(DarkColorScheme()),
                    themeMode: themeNotifier.themeMode,
                    debugShowCheckedModeBanner: false,
                    initialRoute: RouteConst.splash,
                    navigatorKey: AppNavigator.instance.navigationKey,
                    onGenerateRoute: AppRoutes.generateRoute,
                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: [const Locale('ar', 'EG'), const Locale('en', 'US')],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

/// flutter pub run easy_localization:generate -S assets/translations -f keys -o lib/generated/locale_keys.g.dart
