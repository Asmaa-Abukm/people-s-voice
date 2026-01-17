import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../enums/shared_preferences_keys.dart';
import '../managers/shared_preferences/sharedPreferences_manager.dart';

class LocaleManagers {
  static final LocaleManagers _instance = LocaleManagers._internal();
  static LocaleManagers get instance => _instance;
  LocaleManagers._internal();

  Locale _locale = const Locale('ar', 'EG');

  Locale get locale => _locale;

  /// تهيئة اللغة عند بدء التطبيق
  Future<void> initializeLanguage(BuildContext context) async {
    String? savedLang = SharedPreferencesManger.instance.getString(
      SharedPreferencesKeys.language,
    );

    if (savedLang != null) {
      _locale = savedLang == 'en'
          ? const Locale('en', 'US')
          : const Locale('ar', 'EG');
      
      // تطبيق اللغة على EasyLocalization
      await EasyLocalization.of(context)!.setLocale(_locale);
    } else {
      // إذا لم تكن هناك لغة محفوظة، استخدم لغة الجهاز
      Locale deviceLocale = EasyLocalization.of(context)?.deviceLocale ??
          const Locale('ar', 'EG');
      String langCode = deviceLocale.languageCode == 'en' ? 'en' : 'ar';
      _locale = langCode == 'en'
          ? const Locale('en', 'US')
          : const Locale('ar', 'EG');

      // حفظ اللغة المحلية
      SharedPreferencesManger.instance.setString(
        SharedPreferencesKeys.language,
        langCode,
      );
      
      // تطبيق اللغة على EasyLocalization
      await EasyLocalization.of(context)!.setLocale(_locale);
    }
  }

  /// تغيير اللغة
  Future<void> changeLang(BuildContext context, String langCode) async {
    try {
      // تحديث اللغة المحلية
      _locale = langCode == 'en'
          ? const Locale('en', 'US')
          : const Locale('ar', 'EG');

      // حفظ اللغة في SharedPreferences
      SharedPreferencesManger.instance.setString(
        SharedPreferencesKeys.language,
        langCode,
      );

      // تطبيق التغيير على EasyLocalization
      await EasyLocalization.of(context)!.setLocale(_locale);
    } catch (e) {
      debugPrint('Error changing language: $e');
      // في حالة الخطأ، استخدم اللغة الافتراضية
      _locale = const Locale('ar', 'EG');
      SharedPreferencesManger.instance.setString(
        SharedPreferencesKeys.language,
        'ar',
      );
    }
  }

  /// الحصول على اللغة الحالية
  String getCurrentLang() {
    return SharedPreferencesManger.instance.getString(
          SharedPreferencesKeys.language,
        ) ??
        'ar';
  }

  /// الحصول على Locale الحالي
  Locale getCurrentLocale() {
    String langCode = getCurrentLang();
    return langCode == 'en'
        ? const Locale('en', 'US')
        : const Locale('ar', 'EG');
  }

  /// التحقق من أن اللغة عربية
  bool isArabic() {
    return getCurrentLang() == 'ar';
  }

  /// التحقق من أن اللغة إنجليزية
  bool isEnglish() {
    return getCurrentLang() == 'en';
  }
}
