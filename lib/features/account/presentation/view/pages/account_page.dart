import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/enums/controller_status.dart';
import 'package:people_voice/core/managers/route/navigator_manager.dart';
import 'package:people_voice/core/resource/constants/route_const.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/widgets/custom_botton.dart';
import 'package:people_voice/features/account/presentation/provider/account_provider.dart';
import 'package:people_voice/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:people_voice/core/locale/language_provider.dart';
import 'package:provider/provider.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  AccountProvider? _provider;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _provider = Provider.of<AccountProvider>(context, listen: false);
        _provider?.addListener(_handleProviderChanges);
      }
    });
  }

  void _handleProviderChanges() {
    if (!mounted || _provider == null) return;

    final provider = _provider!;

    // Handle logout success
    if (provider.logoutStatus == ControllerStatus.loaded) {
      provider.logoutStatus = ControllerStatus.initial; // Reset immediately
      AppNavigator.instance.pushReplacementAll(name: RouteConst.splash);
      return;
    }

    // Handle logout error
    if (provider.logoutStatus == ControllerStatus.error &&
        provider.logoutError != null) {
      final errorMessage = provider.logoutError!.message;
      provider.logoutError = null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage),
          backgroundColor: context.errorWithoutListen,
        ),
      );
    }
  }

  @override
  void dispose() {
    _provider?.removeListener(_handleProviderChanges);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        return Consumer<LanguageProvider>(
          builder: (context, provider, child) {
            return Scaffold(
              backgroundColor: context.background,
              body: SafeArea(
                child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSizes.instance.mediumMargin,
                        vertical: AppSizes.instance.largeMargin,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(height: AppSizes.instance.extraLargeMargin),

                          // Profile Icon
                          Container(
                            width: 120.w,
                            height: 120.h,
                            decoration: BoxDecoration(
                              color: context.primary.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.person,
                              size: 60.sp,
                              color: context.primary,
                            ),
                          ),

                          SizedBox(height: AppSizes.instance.largeMargin),

                          // Account Title
                          Text(
                            LocaleKeys.my_account.tr(),
                            style: AppStyles.instance.largeBoldText.copyWith(
                              fontSize: 24.sp,
                              color: context.textPrimary,
                            ),
                          ),

                          SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                          // Profile Button
                          Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: AppSizes.instance.mediumMargin,
                              vertical: AppSizes.instance.smallMargin,
                            ),
                            decoration: BoxDecoration(
                              color: context.surface,
                              borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
                              border: Border.all(
                                color: context.border,
                                width: 1,
                              ),
                            ),
                            child: ListTile(
                              leading: Icon(
                                Icons.person_outline,
                                color: context.primary,
                                size: 24.sp,
                              ),
                              title: Text(
                                LocaleKeys.profile.tr(),
                                style: AppStyles.instance.mediumBoldText.copyWith(
                                  color: context.textPrimary,
                                ),
                              ),
                              subtitle: Text(
                                LocaleKeys.view_personal_info.tr(),
                                style: AppStyles.instance.smallText.copyWith(
                                  color: context.textSecondary,
                                ),
                              ),
                              trailing: Icon(
                                Icons.arrow_forward_ios,
                                color: context.textSecondary,
                                size: 16.sp,
                              ),
                              onTap: () {
                                AppNavigator.instance.push(name: RouteConst.profile);
                              },
                            ),
                          ),

                          SizedBox(height: AppSizes.instance.mediumMargin),

                          // Language Toggle Button
                          Consumer<LanguageProvider>(
                            builder: (context, languageProvider, child) {
                              final isArabic = languageProvider.isArabic();

                              return Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: AppSizes.instance.mediumMargin,
                                  vertical: AppSizes.instance.smallMargin,
                                ),
                                decoration: BoxDecoration(
                                  color: context.surface,
                                  borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
                                  border: Border.all(
                                    color: context.border,
                                    width: 1,
                                  ),
                                ),
                                child: ListTile(
                                  leading: Icon(
                                    Icons.language,
                                    color: context.primary,
                                    size: 24.sp,
                                  ),
                                  title: Text(
                                    LocaleKeys.language.tr(),
                                    style: AppStyles.instance.mediumBoldText.copyWith(
                                      color: context.textPrimary,
                                    ),
                                  ),
                                  subtitle: Text(
                                    isArabic ? LocaleKeys.arabic.tr() : LocaleKeys.english.tr(),
                                    style: AppStyles.instance.smallText.copyWith(
                                      color: context.textSecondary,
                                    ),
                                  ),
                                  trailing: Switch(
                                    value: !isArabic, // true = English, false = Arabic
                                    onChanged: (value) async {
                                      final newLang = value ? 'en' : 'ar';
                                      await languageProvider.changeLanguage(
                                        context,
                                        newLang,
                                      );
                                    },
                                    activeColor: context.primary,
                                  ),
                                  onTap: () async {
                                    // Toggle language
                                    final newLang = isArabic ? 'en' : 'ar';
                                    await languageProvider.changeLanguage(context, newLang);
                                  },
                                ),
                              );
                            },
                          ),

                          SizedBox(height: AppSizes.instance.mediumMargin),

                          // Theme Toggle Button
                          Container(
                            margin: EdgeInsets.symmetric(
                              horizontal: AppSizes.instance.mediumMargin,
                              vertical: AppSizes.instance.smallMargin,
                            ),
                            decoration: BoxDecoration(
                              color: context.surface,
                              borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
                              border: Border.all(
                                color: context.border,
                                width: 1,
                              ),
                            ),
                            child: ListTile(
                              leading: Icon(
                                themeNotifier.themeMode == ThemeMode.system
                                    ? Icons.brightness_auto
                                    : themeNotifier.themeMode == ThemeMode.dark
                                        ? Icons.dark_mode
                                        : Icons.light_mode,
                                color: context.primary,
                                size: 24.sp,
                              ),
                              title: Text(
                                LocaleKeys.appearance.tr(),
                                style: AppStyles.instance.mediumBoldText.copyWith(
                                  color: context.textPrimary,
                                ),
                              ),
                              subtitle: Text(
                                themeNotifier.themeMode == ThemeMode.system
                                    ? LocaleKeys.system_mode.tr()
                                    : themeNotifier.themeMode == ThemeMode.dark
                                        ? LocaleKeys.dark_mode.tr()
                                        : LocaleKeys.light_mode.tr(),
                                style: AppStyles.instance.smallText.copyWith(
                                  color: context.textSecondary,
                                ),
                              ),
                              trailing: Switch(
                                value: themeNotifier.themeMode == ThemeMode.dark,
                                onChanged: (value) async {
                                  await themeNotifier.setThemeMode(
                                    value ? ThemeMode.dark : ThemeMode.light,
                                  );
                                },
                                activeColor: context.primary,
                              ),
                              onTap: () async {
                                await themeNotifier.toggleTheme();
                              },
                            ),
                          ),

                          SizedBox(height: AppSizes.instance.largeMargin),

                          // Logout Button
                          Consumer<AccountProvider>(
                            builder: (context, accountProvider, child) {
                              final isLoading =
                                  accountProvider.logoutStatus ==
                                      ControllerStatus.loading;

                              return CustomBottom(
                                text: LocaleKeys.logout.tr(),
                                isLoading: isLoading,
                                onPressed: () async {
                                  await accountProvider.logout();
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          },
        );
  }
}

