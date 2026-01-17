import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:people_voice/core/locale/language_managers.dart';

class LanguageProvider extends ChangeNotifier {
  Locale _currentLocale = const Locale('ar', 'EG');
  bool _isLoading = false;

  Locale get currentLocale => _currentLocale;
  bool get isLoading => _isLoading;

  /// تهيئة اللغة عند بدء التطبيق
  Future<void> initializeLanguage(BuildContext context) async {
    try {
      _isLoading = true;
      notifyListeners();

      await LocaleManagers.instance.initializeLanguage(context);
      _currentLocale = LocaleManagers.instance.getCurrentLocale();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error initializing language: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  /// تغيير اللغة
  Future<void> changeLanguage(BuildContext context, String langCode) async {
    try {
      _isLoading = true;
      notifyListeners();

      // تحديث اللغة في LocaleManagers (سيقوم بتحديث EasyLocalization تلقائياً)
      await LocaleManagers.instance.changeLang(context, langCode);
      
      // تحديث _currentLocale بعد تغيير اللغة
      _currentLocale = LocaleManagers.instance.getCurrentLocale();
      
      // إشعار جميع المستمعين بالتغيير (سيقوم بإعادة بناء MaterialApp)
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('Error changing language: $e');
      _isLoading = false;
      notifyListeners();
    }
  }

  /// الحصول على اللغة الحالية
  String getCurrentLang() {
    return LocaleManagers.instance.getCurrentLang();
  }

  /// التحقق من أن اللغة عربية
  bool isArabic() {
    return LocaleManagers.instance.isArabic();
  }

  /// التحقق من أن اللغة إنجليزية
  bool isEnglish() {
    return LocaleManagers.instance.isEnglish();
  }

  /// تحديث اللغة من SharedPreferences (في حالة التغيير من خارج Provider)
  void updateFromSharedPreferences() {
    _currentLocale = LocaleManagers.instance.getCurrentLocale();
    notifyListeners();
  }
}
