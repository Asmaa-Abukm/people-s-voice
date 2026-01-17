import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:people_voice/core/managers/locator/manager_locator.dart';
import 'package:people_voice/core/resource/sizes/app_styles.dart';
import 'package:people_voice/core/theme/theme.dart';
import 'package:people_voice/features/account/presentation/view/pages/account_page.dart';
import 'package:people_voice/generated/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:people_voice/features/home/presentation/view/pages/main_page.dart';
import 'package:provider/provider.dart';

import '../../../../../core/locale/language_provider.dart';
import '../../../../complaint/presentation/provider/complaint_provider.dart';
import '../../../../complaint/presentation/view/pages/my_complaints_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PersistentTabController _controller;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final complaintProvider = Provider.of<ComplaintProvider>(
        context,
        listen: false,
      );
      complaintProvider.fetchAllComplaints(isRefresh: true);
    });

    _controller = PersistentTabController(initialIndex: 0);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
        builder: (context,provider,child) {
        return Consumer<ThemeNotifier>(
          builder: (context, themeNotifier, child) {
            return PersistentTabView(
              context,
              controller: _controller,
              screens: _buildScreens(),
              items: _navBarsItems(context),
              backgroundColor: context.bottomNavBackground,
              decoration: NavBarDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
                colorBehindNavBar: context.background,
              ),
              navBarStyle: NavBarStyle.style15,
              handleAndroidBackButtonPress: true,
              resizeToAvoidBottomInset: true,
              stateManagement: true,
              hideNavigationBarWhenKeyboardAppears: true,
            );
          },
        );
      }
    );
  }

  List<Widget> _buildScreens() {
    return [
      const MainPage(),
      const MyComplaintsPage(),
      // const SubmitComplaintPage(),
      // const GovernmentEntitiesPage(),
      const AccountPage(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems(BuildContext context) {
    return [
      // Home
      PersistentBottomNavBarItem(
        icon: Icon(Icons.home_outlined, color: context.textSecondary),
        title: LocaleKeys.home.tr(),
        activeColorPrimary: context.primary,
        inactiveColorPrimary: context.textSecondary,
        textStyle: AppStyles.instance.smallText.copyWith(fontSize: 10),
        contentPadding: 0,
      ),
      // Complaints
      PersistentBottomNavBarItem(
        icon: Icon(
          Icons.assignment_outlined,
          color: context.white,
          size: 20,
        ),
        title: LocaleKeys.complaints.tr(),
        activeColorPrimary: context.primary,
        inactiveColorPrimary: context.textSecondary,
        textStyle: AppStyles.instance.smallText.copyWith(fontSize: 10),
        contentPadding: 0,
      ),
      // Submit Complaint (FAB)
      // PersistentBottomNavBarItem(
      //   icon: Container(
      //     width: 56.w,
      //     height: 56.h,
      //     decoration: BoxDecoration(
      //       color: AppColors.primary,
      //       shape: BoxShape.circle,
      //     ),
      //     child: const Icon(Icons.add, color: AppColors.white, size: 28),
      //   ),
      //   title: "تقديم شكوى",
      //   activeColorPrimary: AppColors.primary,
      //   inactiveColorPrimary: AppColors.primary,
      //   textStyle: AppStyles.instance.smallText.copyWith(
      //     fontSize: 10,
      //     color: AppColors.primary,
      //   ),
      //   contentPadding: 0,
      // ),
      // Government Entities
      // PersistentBottomNavBarItem(
      //   icon: const Icon(Icons.business_outlined),
      //   title: "الجهات الحكومية",
      //   activeColorPrimary: AppColors.primary,
      //   inactiveColorPrimary: AppColors.grey,
      //   textStyle: AppStyles.instance.smallText.copyWith(fontSize: 10),
      //   contentPadding: 0,
      // ),
      // Account
      PersistentBottomNavBarItem(
        icon: Icon(Icons.person_outline, color: context.textSecondary),
        title: LocaleKeys.account.tr(),
        activeColorPrimary: context.primary,
        inactiveColorPrimary: context.textSecondary,
        textStyle: AppStyles.instance.smallText.copyWith(fontSize: 10),
        contentPadding: 0,
      ),
    ];
  }
}
