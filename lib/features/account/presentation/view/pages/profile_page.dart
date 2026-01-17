import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:people_voice/core/managers/shared_preferences/sharedPreferences_manager.dart';
import 'package:people_voice/core/resource/sizes/app_sizes.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/core/widgets/custom_app_bar.dart';
import 'package:people_voice/core/enums/shared_preferences_keys.dart';
import 'package:people_voice/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        // Get user data from SharedPreferences
        final firstName = SharedPreferencesManger.instance.getString(
          SharedPreferencesKeys.firstName,
        ) ?? '';
        final lastName = SharedPreferencesManger.instance.getString(
          SharedPreferencesKeys.lastName,
        ) ?? '';
        final email = SharedPreferencesManger.instance.getString(
          SharedPreferencesKeys.email,
        ) ?? '';
        final phone = SharedPreferencesManger.instance.getString(
          SharedPreferencesKeys.phoneNumber,
        ) ?? '';
        final userId = SharedPreferencesManger.instance.getInt(
          SharedPreferencesKeys.userId,
        );

        return Scaffold(
          backgroundColor: context.background,
          appBar: CustomAppBar(
            onMenuTap: () => Navigator.pop(context),
          ),
          body: SingleChildScrollView(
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

                // Full Name
                if (firstName.isNotEmpty || lastName.isNotEmpty)
                  Text(
                    '$firstName $lastName'.trim(),
                    style: AppStyles.instance.largeBoldText.copyWith(
                      fontSize: 24.sp,
                      color: context.textPrimary,
                    ),
                  ),

                SizedBox(height: AppSizes.instance.mediumMargin),

                // User ID
                if (userId != null)
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSizes.instance.mediumPadding,
                      vertical: AppSizes.instance.smallPadding,
                    ),
                    decoration: BoxDecoration(
                      color: context.surface,
                      borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
                      border: Border.all(
                        color: context.border,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'ID: $userId',
                      style: AppStyles.instance.smallText.copyWith(
                        color: context.textSecondary,
                      ),
                    ),
                  ),

                SizedBox(height: AppSizes.instance.extraLargeMargin * 2),

                // Email Section
                if (email.isNotEmpty)
                  _buildInfoCard(
                    context: context,
                    icon: Icons.email_outlined,
                    label: LocaleKeys.email.tr(),
                    value: email,
                  ),

                SizedBox(height: AppSizes.instance.mediumMargin),

                // Phone Section
                if (phone.isNotEmpty)
                  _buildInfoCard(
                    context: context,
                    icon: Icons.phone_outlined,
                    label: LocaleKeys.phone_number.tr(),
                    value: phone,
                  ),

                SizedBox(height: AppSizes.instance.extraLargeMargin),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoCard({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: AppSizes.instance.mediumMargin,
        vertical: AppSizes.instance.smallMargin,
      ),
      padding: EdgeInsets.all(AppSizes.instance.largePadding),
      decoration: BoxDecoration(
        color: context.surface,
        borderRadius: BorderRadius.circular(AppSizes.instance.mediumRadius),
        border: Border.all(
          color: context.border,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: context.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppSizes.instance.smallRadius),
            ),
            child: Icon(
              icon,
              color: context.primary,
              size: 24.sp,
            ),
          ),
          SizedBox(width: AppSizes.instance.mediumMargin),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppStyles.instance.smallText.copyWith(
                    color: context.textSecondary,
                  ),
                ),
                SizedBox(height: AppSizes.instance.smallPadding / 2),
                Text(
                  value,
                  style: AppStyles.instance.mediumBoldText.copyWith(
                    color: context.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
