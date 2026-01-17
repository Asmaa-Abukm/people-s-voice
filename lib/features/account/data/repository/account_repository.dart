import 'package:people_voice/core/enums/shared_preferences_keys.dart';
import 'package:people_voice/core/managers/shared_preferences/sharedPreferences_manager.dart';
import 'package:people_voice/features/account/domain/repository/base_account_repository.dart';

class AccountRepository implements BaseAccountRepository {
  @override
  Future<void> logout() async {
    // Remove all user-related data
    await SharedPreferencesManger.instance.remove(SharedPreferencesKeys.token);
    await SharedPreferencesManger.instance.remove(SharedPreferencesKeys.sessionId);
    await SharedPreferencesManger.instance.remove(SharedPreferencesKeys.email);
    await SharedPreferencesManger.instance.remove(SharedPreferencesKeys.phoneNumber);
    await SharedPreferencesManger.instance.remove(SharedPreferencesKeys.firstName);
    await SharedPreferencesManger.instance.remove(SharedPreferencesKeys.lastName);
    await SharedPreferencesManger.instance.remove(SharedPreferencesKeys.userId);
  }
}

